Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391713;
	b=XJI1beDPLra2dz8wZr8OPj37hpsC8trfPefQaTTcAROnXUvslOWKVxnXO9glRpHnPCpj
	 1p17jsg4DMLxVW25tTBdsZxcOjerMecaDk0xsqvJ0QXootW9PntOzPu5jBnVDnfBsZTQo
	 K95Px8RlrzEQ6192V4ZbdshKvkerd8Y1idyt6ZgcCQUfqdvdzKvEWa0esIhLD+gEZAri5
	 hbX5lhGrkfoOJJhTmVYwYIfJy55hKmu3Xhkuor60PCKG8iCEtHepalpc+BQ4qWtlFLXwS
	 XbvfAz8CWoyyJUB/A9sNRputAx5qwIcNVxd08Fd+JpvkHPTmllbYjCtHyBncNEt+mJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
	b=b2UYmoq9W7H0WNL3NnyTOltqOt6F3HgFddDMVMOAmI8o/OE6dsa8MYqKM/Z3yFocK7tV
	 z7vAB0PNKx1fyKCjnX5L4bWW/nZ40v/3FcQjGL0P0gnEVKuXUfMS+2UdQT22HcRpf8XtE
	 0bnJ6dbDGINg3dG/BDVmGoGWd6ow1zHkK8BqCoL43Xd8ka9YV3WcpQGudHFpWbiTyr3U9
	 N3egwzFIwNE7zx4FK6EsjNare8YXSjRK2b9ipvHYBBXhEeoC3HGs/BsnNOMwq0nsltTsJ
	 X5TY3aRyv6ma3byAmL4MaA3h0oYKUVcztf6RVyHD6yah9ybPFWD3Gs8iahkTJZqD33Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CYM9i11V;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648A2606A323
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 17:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648A2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CYM9i11V
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so7034298eec.0
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 09:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391711; x=1798996511; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
        b=CYM9i11VaVj3pQOJ6fBUs2vlQoMdeO+VMe6Ke8zu5BcDHJBK/g2K8v2ZNLwzHJt475
         zvgZydrEUJaDzbzkK5zEQ8Epfn2fnVXJ+1JFZPOIZsToSZb84zoRz1k04NF5XxuxCKbw
         GSIHie4r7L8Z8ddLEiJtEni32h6+bh9dyGr7u3+1M+G7xHFbWUdiJ7cXEchtfN8MiU0J
         5fSlpxDVtTLDGaQhAQceJI/izXn7lM+/hq+s/KFeLtTiSesZ0LS7EcPWFmBnLB+UhAtV
         haUy9boj16jjVlr/dubk40xmrt/8ivffddKEtTOqzpS+KYKAGZioCubXZF4dXW8n6Y0Y
         STIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391711; x=1798996511;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
        b=kyjJmfGdjsOta5RDPG6jaNMCIlni9Wt3vLb2xv37DtDhjb4tsRHSM4CW51zgNnaAo8
         QjEkzGOZc4+H38kEyaCczOj88uCVP50xKHf/WnWdPanhnHIGg1l2eJnnVqd+Ppm+I9kC
         kpPAaUUQBHPS9qaQbHdn2RgKYxd7Nw3YJ+yRf1eW4Ik0Qgm1niUvGj7hEpQ4LHEmc81L
         rR2GggeY5agl2vIVreX01PPA1Fflm9TM+eI6xkXUviGJyg1cSrPJ245gIegqDE0GTo84
         JdegX+ClCb8jPo6Bb04rHid+012iWGOLCv0yMPJurDiAjlNXbIyJxAVNJ9V8chdZVruJ
         LM/A==
X-Gm-Message-State: AB4q+uHKKz03/ilUijSZ3C94B3d1167KBGidBnDSeiiqW/D3Y/Kcdix2
	JFJTD8GIlv/OEaAtl6ALQvYM2lUrx6eZR2+vUf+21a3TTYjX7DaFJmAw
X-Gm-Gg: AZFdTZftZmgZ9AYO05KESMGU41h0MCNKy188AcdqPklh/dbbfHnVzw9pkwGTXNlmbLb
	TbbqVB/BlUXcLcr/rlRD80QGxRVWLIHRDvvPcsuTOqaagmeMKhpA6jZ/61mr/bK3VPqY+WuO7zn
	XcsvLmm79qKx4YvcSEYlYtB1hDowe1hJvNZSw1IpPo91qZ5WumNyVfBvs7eiwAN0pzFIlfxVJ6N
	G8swfl6FMtOiMi65jUSS1M6GH0fD8AoOjXigPwASyBt9mC8llP1IJE+rkz90Hn47D66XRb69j7r
	JwGs3C9WIH7f1XNAJaLBevehCalPX2cvyYw3nsOR+nbpS6PRfRos2l4IK13FPyLNBRWTIp+cfek
	/HfI4o8hM+acphVOfFCJ+GOdJxpvZYFBqoz2GoO7cSnRZ1HUV5jvzhsq0nZlfps/1N5GmJkL4F2
	tYI1rZdvAs8L3cEqd+ubicc4sn7Jh8andFbix+5QYyypd2imG57Df8FRIAOUrXPEjWYQULs46Dx
	7gD5la87TyWubJvl95IqSMCWl3zU8vIMmNNnUQgqj/1Z+vuiVxPc9bamssXE8BcT/sYjzNBj8Ly
	FrqhWseWfOiHlAu6/7dN9m1ZSIDgMrXMtnUtyB48QV2O0VrMjhAHPwiE5v3rbCEtIH8qnDcZE9/
	gtoYpyfa8meJQYgMExoMoD8w=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr26968641eec.14.1798391711458;
        Sun, 27 Dec 2026 09:15:11 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm35329603eec.11.2026.12.27.09.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:11 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+705c4b84e2357b9d@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
Date: Sun, 27 Dec 2026 09:14:48 -0800
Message-ID: <20261227171446.1873479-3-bestswngs@gmail.com>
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
Signed-off-by: Weiming Shi <bestswngs@gmail.com
---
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

