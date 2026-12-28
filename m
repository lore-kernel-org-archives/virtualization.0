Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478802;
	b=eG43apzyIn5xsmDQ8u8XKRx+Sba8gJEg7AXh5gSCsrGcIsJ7FN9gn/zhsQBCfoNTCGeP
	 Nw7Uup1ubGcZXZyH25hg6eQzTs2kM4IB7wGIFb1ujxfVTJLyzuBKjjRW9JpHL0MZBZzha
	 BSpvvvHDJpJ7+6pKClpnEcWpFGj9nQw7Lc7v/WFeLCT2SiIYssNmpVkESovL8+Yktxlno
	 M6m+Wz/WvGuJzOs6IUfaJKqYW867SMUdcFLJvU5AE+mNTSGAoPrYmmZyM7JjND2AkV0DA
	 hdLl2TxL6mX3VOWKq5B+XT6kcIw8717feWPk1igjGXSZMUNabwGm8011dNUq0+kp6TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
	b=h5gkGmg8urc5LCdtAClWyHl4+9nHT5eafuOfPVm1Mrv4csUryjUv6X8SwGQZc1X58zKW
	 ndScTuIAyOzGld17fkmGpGtIn7HuBK4SeasFQ78Dtk7ppoFg078Gm9A+yPjsXy87uO3qd
	 iObCbTUD0tUQ5Ue1jax7zEvkqS62n/Ca09+UyiHgMvVRjXsyfUvcjRrfFCO+4n6biwGWA
	 GWYHBpZjZly+KrKM8sBo08h30RI975i7mFSEHVrlMAviS6+PbkeVDBS+Lv6WcM4g0zJBq
	 ISMFcErdUadq7evrrFxNJbcMGGMLpjSfjJw2EVI84GIYiumxXOgdg116RSBjvmNm8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNvpMe7T;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893AF606A335
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 17:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 893AF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNvpMe7T
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1d46385cc5aso809406c88.0
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 09:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478802; x=1799083602; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
        b=jNvpMe7TgQbUNxCewrFUnr/g8Uorj8LVf+GPVQb/3N94yg0SRAPdoxpw8IYfbrrd6i
         rJNiCp+mv4UXr7u6w9QaBcnHhsLgxWo6gHusvtxLDwY03m3+AU/qmQsPLuQH7MCDxL2s
         KP98IQ07He2QqnUDh1wQvda9idUa8Ujq91oGQbRtlg7IbpbLwj2lz3diOfVcTigaHyHI
         43uuvWTaXQtk0ZdhSCWzAPabzlYzQPzdlrfnIiuN0B16nXnez6bpv4pP9t/wOgm8WPpK
         Noavd2qQ+QgBcj3jamgqD2rSyIrnr6PgATOuB2nns/eMFHwbQcMiMZAHtZcrvNTv9AjW
         EkMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478802; x=1799083602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
        b=MjBQmQLIAltneDTGFWGbdCAlVy7D2mA/PHKt7a8V7S+mSlkOgyBE6guxMlOsn65o/u
         sfD2iL02ppDyLHj3M0ZCAeyqVlitvFFM2ri2eNvkZa+BKJLD1+Oauk/nKLLT9C442xej
         F2duTzYS8mDmrWp2jAT+5y+JVGXiyvGvTQHp99whsY6hg8P2j/BbpEBb2Yhsq9hrnkr0
         UH5WZ6E3sk9jzoXXn/woGjxgevtWH9MPGgFyzDGtdtC9K03wBhWImj5kvbURxPpT/qB5
         pT8GJddovBIFRoSXrA6EQzo/XpNifxrwoT+pTjFGnwEipzz2OuAjxRz79bD0fdRBUWBY
         UeFg==
X-Gm-Message-State: AB4q+uGBGO6m7wj0t1JBrJWrvVAZBe7hIKNt8zVbnEio/M6P/HiCYNBi
	rk3b6GTbUzDIcnzV3vCyJ4vu5XGqdoGujMmwnUUVwxwHuhbE5PqvhhHp
X-Gm-Gg: AZFdTZdHVUGCNo0AH0U5D+Pc0YtNdGRdBh9VPxpYT7W/nvy2m+T6zVMGVtUdsho3TT4
	ufnymp1KJcXfPpt8SwxjuOhEu1jfmD+gqZ2u4mkG4q7qxS/TmzHXG2nx7ddNlHojhU2Lne9xyjj
	wq3eELjecx2ffhOlC0hYDgkWH50Q6zXDGWVueAHjxJBhcVgRCkVO4QYcgzeo2xSM1D7xLXArJPz
	wIonh1i46OYurC9bTRWFnwIx2vNQ5kb+ebrF2XgPkH0/k9GMgcJpobHZ+mKGYRZjQ7hTEug7sPf
	LLEJzJP5tYloxwgn1JJ/PlZdWEoEMY1AwcyVSXFDeyp+tDJ3+Srp9OJbxspo2J43kOiLJZ/Q/ZN
	/nCJkU6C5ChxNaUXjZkMoz/qa8HNDZL5p5KUfris2egb2cm7LvYmEoKCIpM1N6oj3ou0pal9+tC
	sO+Y83P3uUpky+/mfsDvUG5katlq+OMQJN+HTuPql8FVNEkAzG3H+3EuR1wkSCR77HH3Qoghp3n
	CKhslfTw/c9+DxrOTftzms52z93yzFlYFhvosAnW6nPQe/wI7x/+SDU8fKQYCmTv6Idyw9t3e+F
	Cky9ruvttdDZPBBt9mSp4XidIPbm8LChU3+E7irPZp+BYcBtJYPT4oogb9jo4TkAD0/D9MI7F3B
	t8PHqo1efDTUUN4q0+MoaOwY=
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr17849390c88.29.1798478801540;
        Mon, 28 Dec 2026 09:26:41 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm84163430c88.7.2026.12.28.09.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:26:40 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+705c4b84e2357b9d@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
Date: Mon, 28 Dec 2026 09:26:00 -0800
Message-ID: <20261228172556.1463887-5-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtsnd_chmap_parse_cfg() calls virtsnd_pcm_find_or_create() for each
channel map's hda_fn_nid. When a device reports at least one PCM
substream on one functional group node ID and a channel map on another
node ID without PCM substreams, snd->pcm_list contains a virtio_pcm
entry with zero substreams.

The first loop of virtsnd_pcm_build_devs() skips entries with no
substreams and leaves vpcm->pcm NULL, but the final loop lacks that
check and passes vpcm->pcm to snd_pcm_set_managed_buffer_all(), causing
a NULL pointer dereference in preallocate_pages_for_all() during
virtsnd_probe():

  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: 0010:snd_pcm_set_managed_buffer_all (sound/core/pcm_memory.c:404)
  Call Trace:
   virtsnd_pcm_build_devs (sound/virtio/virtio_pcm.c:489)
   virtsnd_probe (sound/virtio/virtio_card.c:244)
   virtio_dev_probe (drivers/virtio/virtio.c:349)
   really_probe (drivers/base/dd.c:637 drivers/base/dd.c:715)

Skip entries with a NULL vpcm->pcm in the final loop of
virtsnd_pcm_build_devs(), matching virtsnd_chmap_build_devs().

Found with an LLM-assisted code review and reproduced in QEMU; fix and
changelog drafted with AI assistance and build-tested.

Fixes: 29b96bf50ba9 ("ALSA: virtio: build PCM devices and substream hardware descriptors")
Cc: stable@vger.kernel.org
Reported-by: <co+705c4b84e2357b9d@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Fix malformed Signed-off-by trailer missing closing '>' (Sashiko)
v1: https://lore.kernel.org/linux-sound/20261227171446.1873479-3-bestswngs@gmail.com/

 sound/virtio/virtio_pcm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/virtio/virtio_pcm.c b/sound/virtio/virtio_pcm.c
index ec2a0a883b2b..629104d7072c 100644
--- a/sound/virtio/virtio_pcm.c
+++ b/sound/virtio/virtio_pcm.c
@@ -472,6 +472,9 @@ int virtsnd_pcm_build_devs(struct virtio_snd *snd)
 	}
 
 	list_for_each_entry(vpcm, &snd->pcm_list, list) {
+		if (!vpcm->pcm)
+			continue;
+
 		for (i = 0; i < ARRAY_SIZE(vpcm->streams); ++i) {
 			struct virtio_pcm_stream *vs = &vpcm->streams[i];
 			struct snd_pcm_str *ks = &vpcm->pcm->streams[i];

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

