Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994573;
	b=MCcg+mB6Bk0cMOb3pdwcW+kUKIWtAhess9Qacc0vFG3qGNji5HJYwVATuF1pmpX2FVuv
	 YRaUfqddkrW221STj7Bss6Ci+Bp8YhjmsSB3BksI6v4mud1U5t+o/VVMTxIWZ474hisNj
	 54nYCtPFHcJzR7wKcGECvXTR9ZRoef59ZXhAaHJf9AV2ZZKKtjREAAi0cK4Qd2Kuy2tn/
	 inc6DFbEly3kx+zfeJEmDjD0UmqtRiao2dFxQeiCDdSGg9+YQvfHNDFZLPrUe5fKS5PtO
	 bMpG2YLq98cupUmy7HFjakMwMLiB8TE9x84kAEzVmWrwfELN8Ih3kpjl2kGA3IDrL0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LaouQIzEajwFw1GcQ8SOfJdk+208VXMlVbCjyQRkYqc=;
	b=5LLXLUocdP2zroIS7ZufouTGYt0/l52vHPGaVpPmvHTO8s/3stzqoM9pzWbv55w6O+PR
	 JlebMlzXG6YSHT99S7xLXFmXwO9MAjH/VfYL6AWtVtpOFlNDYE04FPbw/tWIbtjY0pVR8
	 TaYsQd6YSm3x8X+9C4yDVBrRuundeqdCLv+UhJVHWBg+75Ih/KcjsU0qLM6BhWl2iDVpk
	 c2kOHALfJlb+11UsOUrlsQqBT+lyySxCnkoyK1kVYV6rbHrx39U2sKgLQCZNyPi7jRMmI
	 kSjNUTyGP8qRrZB3CosbOorWimkoFd6p1/isLR5APLRkgrpESs06CdlEYpaGYkFLFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyxkC9j+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151DA606A31D;
	Fri, 11 Dec 2026 13:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyxkC9j+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12D971F00A04;
	Fri, 11 Dec 2026 13:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994572;
	bh=LaouQIzEajwFw1GcQ8SOfJdk+208VXMlVbCjyQRkYqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XyxkC9j+bLBmZhnt+OWEV2UoIgRdWNIaUUepHfOWULk9vts/4evgFzD1Bu4knR9CA
	 5qRKVY6sLDlLZ37wdQAO1LTh3b8+V55400FHGAMWueC+lORwPbLT7L1yuPINToywzR
	 fE2jrdIynyKcsyAUVcFaIbYDQwGkpoZbFOFn43PWzKAYaFSaRijFqCI5AgMqxDkGx1
	 TfRreGIvY7HvlcA0DtXZ1/5/yEc045I+CZh7Du4J9y6Zk2BUWbxqvdsueVRgUqUBZ5
	 oF0u5pmfFK1WksFOUK6r37ZWUwOq0dn4X7lcjqVIH6wWI5UqpTOAvrLmTJRFJ4tAif
	 d6zDusyzDR18A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/11] ALSA: virtio: Constrain period_bytes to integer and bounds-check message index
Date: Fri, 11 Dec 2026 13:07:15 +0000
Message-ID: <20261211130835.3757133-7-lee@kernel.org>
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

For 4-bit formats such as SNDRV_PCM_FORMAT_IMA_ADPCM, constraining only
SNDRV_PCM_HW_PARAM_PERIODS allows a fractional period byte size where
buffer_bytes exceeds periods * period_bytes, causing
virtsnd_pcm_msg_send() to index past vss->msgs[vss->nmsgs - 1].

Add an integer constraint on SNDRV_PCM_HW_PARAM_PERIOD_BYTES in
virtsnd_pcm_open(), and guard against !vss->msgs or end >= vss->nmsgs
in virtsnd_pcm_msg_send().

Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
Closes: https://sashiko.dev/#/bug/linux-55523690-71ca-44ff-a615-2ac0d215ba22
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/virtio/virtio_pcm_msg.c | 5 +++++
 sound/virtio/virtio_pcm_ops.c | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
index 72103f606716..0d19a3eada2d 100644
--- a/sound/virtio/virtio_pcm_msg.c
+++ b/sound/virtio/virtio_pcm_msg.c
@@ -228,8 +228,13 @@ int virtsnd_pcm_msg_send(struct virtio_pcm_substream *vss, unsigned long offset,
 	bool notify = false;
 	int rc;
 
+	if (!vss->msgs || !period_bytes || !bytes)
+		return -EINVAL;
+
 	start = offset / period_bytes;
 	end = (offset + bytes - 1) / period_bytes;
+	if (end >= vss->nmsgs)
+		return -EINVAL;
 
 	for (i = start; i <= end; i++) {
 		struct virtio_pcm_msg *msg = vss->msgs[i];
diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
index a4b944a8a484..abb10a9a187e 100644
--- a/sound/virtio/virtio_pcm_ops.c
+++ b/sound/virtio/virtio_pcm_ops.c
@@ -114,6 +114,8 @@ static int virtsnd_pcm_open(struct snd_pcm_substream *substream)
 
 	snd_pcm_hw_constraint_integer(substream->runtime,
 				      SNDRV_PCM_HW_PARAM_PERIODS);
+	snd_pcm_hw_constraint_integer(substream->runtime,
+				      SNDRV_PCM_HW_PARAM_PERIOD_BYTES);
 
 	vss->stopped = !!virtsnd_pcm_msg_pending_num(vss);
 	vss->suspended = false;
-- 
2.56.1.987.g2ec0ab4260-goog

