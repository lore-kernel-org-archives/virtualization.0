Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994579;
	b=qu8AO6xEu+WpvMhnMy/1MtudZP4UdwtyHBswQq6/+WZDflYkl7olWLDAh9hmteN7zB2o
	 uxEcNIQYCrnhZlNnYSqTt0xZ3PVQ2NYKi4t+2d9oaoKQOLxD746YpSFtsGAg8/nE8Vsgb
	 Te+UZuYVoYyzpXhlP6ob4DPluVSX5+wE4jnVYDjqzFUB/xWraGDpdF+KUMdOmzWXjVj9I
	 Rj/htsHjDWZ2G+23XKsL4v//LIg9NUlZgm7N4vwMYJNtfBijgdjidm5aP1ejJw2uuahMO
	 kpUlhqBhlJ/06p2zaA5ceR1cdFQI5/t4k/kSbNb0I1U2xg3YeC8C5OnI6AhXHnvkH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vgIJIy3Xd4adVo6dVIeZcdQw5Gbrsc/21j5myzGHG5c=;
	b=tpjiVG76TlXf9BQkXkPPKFZduesUq9iQiucBB/H0GKMU00bp9x330KoR7FwUJyaRyjY5
	 1+B5FvsXSjrOBDXgHtip+c3x8BQbfuVTvvyqob3FYO78XtDKWmWym0AlZU4U9PKKbLNHP
	 Wk0QJ9fHD67y1OzqWtC7C5ZlJorGbHrbjvmxu76KgFNioMsqFaZnhZED4iZHDGQwBYydi
	 dzR9lpEd4LfixSJT6ihwM8ETYPTGxeaCxkxzd8TV178fHeq9RGJ3yOU95WpXdI0/Ewrv9
	 2Z9cm4RBtGzopEk7hSamHUY0ChUzZ9mOCY1zoiEEBfUz3lmfp5SaQx0ypBjy1fspo7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjLA6Vyx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA7A606A31D;
	Fri, 11 Dec 2026 13:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjLA6Vyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65641F00A04;
	Fri, 11 Dec 2026 13:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994579;
	bh=vgIJIy3Xd4adVo6dVIeZcdQw5Gbrsc/21j5myzGHG5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WjLA6Vyxk4Xjf3rUvfyMi9FcnSMZ/iB3Vvhr4iFs39Je+a2Tyoy46jVE2JKrhbcTg
	 fEgb8zd8a9M2fQoig/LgwdjIpqdktTaRl88ZCbBqK0ZrhNrX3UtfyG1OBlWs8Zdxwe
	 aLCKAhWNQtFqH7DHEkFwkm4nzGPcOADxZoC3CwvP4EFwLcLPz2S+l5DPfHaTDNdoyS
	 9qOstTdXTmGwDgl+JhIpzRWMgxA6DQPuW3wp0l9PszjY7ItL7AnBnNEynSAisQYQXT
	 /b4pPZr5E1PNZkLAf/KZPGED9aHkSyIckVhnJ1FoCNgbgBumm6Do0GsjrKQIwKZRiA
	 f5+J5Uch3r6vQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/11] ALSA: virtio: Always refresh buffer_bytes and hw_ptr in virtsnd_pcm_prepare()
Date: Fri, 11 Dec 2026 13:07:16 +0000
Message-ID: <20261211130835.3757133-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When virtsnd_pcm_prepare() runs with vss->suspended set, it skips
updating vss->buffer_bytes and vss->hw_ptr.  If the buffer size was
reduced after suspend, the stale larger vss->buffer_bytes causes
out-of-bounds indexing into vss->msgs[] on subsequent trigger or
message sends.

Update vss->buffer_bytes and vss->hw_ptr unconditionally in
virtsnd_pcm_prepare().

Fixes: 575483e90a32 ("ALSA: virtio: introduce device suspend/resume support")
Closes: https://sashiko.dev/#/bug/linux-c32d4261-64e3-4172-9143-d26242adb5fa
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/virtio/virtio_pcm_ops.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
index abb10a9a187e..5454a50e4ce3 100644
--- a/sound/virtio/virtio_pcm_ops.c
+++ b/sound/virtio/virtio_pcm_ops.c
@@ -282,9 +282,6 @@ static int virtsnd_pcm_prepare(struct snd_pcm_substream *substream)
 				vss->sid);
 			return -EBADFD;
 		}
-
-		vss->buffer_bytes = snd_pcm_lib_buffer_bytes(substream);
-		vss->hw_ptr = 0;
 	} else {
 		struct snd_pcm_runtime *runtime = substream->runtime;
 		unsigned int buffer_bytes = snd_pcm_lib_buffer_bytes(substream);
@@ -298,6 +295,9 @@ static int virtsnd_pcm_prepare(struct snd_pcm_substream *substream)
 			return rc;
 	}
 
+	vss->buffer_bytes = snd_pcm_lib_buffer_bytes(substream);
+	vss->hw_ptr = 0;
+
 	vss->xfer_xrun = false;
 	vss->suspended = false;
 	vss->msg_count = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

