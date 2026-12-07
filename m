Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610877;
	b=0l8u9R4/ZFLYWwea9Zav06b1Yeyx8c2BxFA4qb05B+cL3GEG9d2iploiE2mUOizpSsnB
	 AVwTcJb04JaENgGGnIESXQxBVk5axqt9gFit/ITz3xVMapz22ZzL6n14evhAbUMTvDaBm
	 0AIfr0v+MljN3UgwpWrdS2HSBx1D0r41hw38z0tv4QvB9UK5IW09qKY7CVlsYXKqrfjKg
	 vc+tM9Vl0UjsNmF4Bz9DYFxH9lOZhy7+wHZoCWXXu4JXYP4+ZmBiYdA8wTwB9HSLEn66C
	 mK6NgEpaDshFv0ZngY39gBDwYAlzm0LbsPDdfIqHsGGcip0knrS+xQFdXy40FOjYOGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610877;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6yfejmbtcn9Jlxs0t/7AFjFj+RRmfGzCDG46zLPscQ4=;
	b=B817SPp2M+HKKAdZMPcdV4tqq4kYlliKAMZzwg0ByDRRTAAzJsDePfkukOnD8uJtfvp1
	 Rb8xetHtiWmWN9eVpsAvFJ40SCuVRNzNG4tNDbG/lT79bJz/0i1Fec42RYjG5uk1QcQUr
	 KGevIOOZEZNpHrLKBbdd5g/WtlcUocisU3+l7GmngX5ZHu9xR9kFPSJp9n6rhyYryyDlP
	 pTEzG1/5zbQKoOYcB0jJaizDZB/ZJFxr0C0LdelNZLliDuuXmpVHRVyXmqTNofdhslMpC
	 j3oislY7yvgzOS+cNzCMa/3dgVrdSRxyPKqtiu6GspG/r8u+N9KvtLcxa2AY4HNqeRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHa9Bge+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20261606A31F;
	Mon,  7 Dec 2026 02:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHa9Bge+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610877;
	b=AZj7PNlcYyBhgnTbf5Z9y6AY0FoD8d7dRbA90XL+h6MZHDgDth5gN/nonv5GM7JjS6fD
	 WgCuMDjYKv5G5MkCMJ9AviC/AB4TKwSiNy9ClH6uygKjI44L3s6SaasvvBnHuy1yvaEmM
	 KD505456uPZdzBB4tKpNkquvatbVBdi+J2wslegq+oCDR7qgtW/+n691wp4ogfvObV4tK
	 a4fWSnlOr5Zn5LhlLEjzpUD2HlhB3RFk6hCnlpxYgFSH0Eh5y0iAZUy3rSQUfb8h70JzC
	 jmx+J4jLw9YKuEBUsgwkVGmkzKFOrZAMHe+zMddpGs50fByLg7ObsJPo6Ql4aj0tl6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610877;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6yfejmbtcn9Jlxs0t/7AFjFj+RRmfGzCDG46zLPscQ4=;
	b=oSEM0Ic4Bru7gqavzxr7tnTzr4d+Stp4/s2BO+ZhRmMvpNL/nGp2W/gn7QWuFyf0NFZZ
	 nKuTGmp8Owo4+40UmMAeJ32uqQFNTQuev/RToHAl3F0jT0vlbf6GCxtBao1hO2JkQZr9n
	 LgniqSiiN6MBIzSMS8+iefKSb0Oggd1RF3kXJ7r9irw/MYhK83f18TTqyf7XFHg2yOZR6
	 N6oJyQ71rUXBQVAM9ljN33oE7UgYkdtgjTTIrfMsRNXDQ/iR4nQf3oTBYxgh//4t51Cam
	 UY6MdohmBTmi9wNsnL6FXI/Vt6GTmhUML207xtJ9U6HW/VvdLbZwuuLOrEtE0T1nEaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B2E51F00936;
	Mon,  7 Dec 2026 02:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610876;
	bh=6yfejmbtcn9Jlxs0t/7AFjFj+RRmfGzCDG46zLPscQ4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dHa9Bge+/y8BfPBMylOXRk0v88PkWLGzx89nDJXsWuPGb+L9mkg532VLTTTLRMsBF
	 OnPXbMmgznNa5fasE74apoy3arH0qqvQCVUL3DLkSR+Lvk7d6TmdLD4gktaUbHbF/D
	 mbh7iac2tTMYr+bLrNDe93IOC6A9IPUmPfXvrjtq8SyBoRWWGojgVSDkqFO5QOQWC1
	 R4mWTXc3n5MJfX/S0JARKIiPRQuomzQab/Fd8ybKTkDjgtT7I5uhK3632aHcqRqnV2
	 1AWTyjRqyflXr1s3eWVRuCrEij1asVB2FHkuGjF2w1STpuD80sZeXloqtXRcBvlOQV
	 tjIziBA1OeXyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1A1150A5A;
	Mon,  7 Dec 2026 02:34:35 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Subject: [PATCH v34 00/16] ALSA: virtio: preserve PCM progress
Date: Mon, 07 Dec 2026 11:34:00 +0900
Message-Id: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5WOMQ7CMAxFr4IyY9TUKVAm7oEY0tRQI0iQUyIQ6
 t1JYGGE8T99P/+niiRMUW1mTyWUOHLwOaCZz5QbrD8ScJ+Bqqt6qbVGOPAdEsvIAaLvQciFRPL
 I3NszmEpbs+6aBldrlR1XoXzwfrDbf3K8dSdyY5GWRmcjQSfWu6GgGG7ZeggCnu5jKQwcxyCP9
 8SEdTH9uibXoQJDbdOuWkJdu+3xYvm8cOGiypyE+J8Ps0+jbdHYviFH375pml4MedTXUAEAAA=
 =
X-Change-ID: 20261113-fix-virtio-snd-recovery-final-401a48b55378
To: linux-sound@vger.kernel.org, 
 Anton Yakovlev <anton.yakovlev@opensynergy.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Cc: tiwai@suse.com, perex@perex.cz, mst@redhat.com, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 linux-doc@vger.kernel.org, Takashi Iwai <tiwai@suse.de>, 
 Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796610869; l=3405;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=H4+Fwi1cunQZqk1O6uHF/oviDcU71hGHdfGUzbB+dGg=;
 b=9DFe5ZxyIHV2s1AIRpnwonPr/lPmn5Hy+t1f+0NSLtBqfF/ZZfdwITZ9q9W95IdVkjTUf4Po+
 Ud41Y3DvVmTA1kmVcZgbsDtKNDTH4wV4788jnMJusaYQwYF1LTM5Wob
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com

This series keeps capture and playback accounting consistent across
short transfers, PCM control failures and recovery.

v34 drops the prepare_complete callback and the linked-buffer locking
patch. The latter is covered by bedefcbb8a08 on sound.git for-next.
Virtio-snd handles prepare failures in the driver.

I tested linked duplex with JACK2 on ARM64 QEMU. Start and stop worked.
With a playback re-prepare error injected before START, capture started
briefly and ALSA stopped it when playback rejected START. JACK received
-EPIPE. Relaunching JACK on the same VM restored capture and playback.

I also tested RW and MMAP with a physical microphone on macOS VZ.
First open and reopen captured audio on all four boots. The first
second of each initial capture was silent. No START timeout occurred.

v33: https://lore.kernel.org/linux-sound/20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com/
Prepare rollback: https://lore.kernel.org/linux-sound/87pkvhtq07.wl-tiwai@suse.de/

Assisted-by: LLM

---
Joonho Lee (16):
      ALSA: pcm: mark stop-threshold accesses for capture policy sampling
      ALSA: pcm: report partial progress under the stream lock
      ALSA: pcm: add an optional reset operation under the stream lock
      ALSA: virtio: propagate playback send failures through ACK
      ALSA: virtio: Recover PCM state after a failed start
      ALSA: virtio: Retain queued messages through device reset
      ALSA: virtio: bound PCM transfers and retain DMA buffers
      ALSA: virtio: Keep control payloads alive through DMA completion
      ALSA: virtio: wait through signals for PCM teardown
      ALSA: virtio: use request-owned capture and serialize recovery
      ALSA: virtio: prioritize capture period work
      docs: describe virtio-sound capture options
      ALSA: virtio: reject invalid playback completions
      ALSA: pcm: add an explicit application pointer to indirect playback transfer
      ALSA: virtio: preserve playback progress across pause and buffer access
      ALSA: virtio: settle PCM control state from late replies

 Documentation/admin-guide/kernel-parameters.txt |   14 +
 Documentation/sound/alsa-configuration.rst      |   36 +
 include/sound/pcm-indirect.h                    |   24 +-
 include/sound/pcm.h                             |   22 +
 sound/core/oss/pcm_oss.c                        |    2 +-
 sound/core/pcm.c                                |    3 +-
 sound/core/pcm_lib.c                            |   69 +-
 sound/core/pcm_native.c                         |   50 +-
 sound/virtio/virtio_card.c                      |  159 +-
 sound/virtio/virtio_card.h                      |    6 +
 sound/virtio/virtio_ctl_msg.c                   |  433 ++++-
 sound/virtio/virtio_ctl_msg.h                   |   40 +-
 sound/virtio/virtio_kctl.c                      |  109 +-
 sound/virtio/virtio_pcm.c                       |  105 +-
 sound/virtio/virtio_pcm.h                       |  194 +-
 sound/virtio/virtio_pcm_msg.c                   |  821 ++++++++-
 sound/virtio/virtio_pcm_ops.c                   | 2202 +++++++++++++++++++++--
 17 files changed, 3938 insertions(+), 351 deletions(-)
---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261113-fix-virtio-snd-recovery-final-401a48b55378

Best regards,
--  
Joonho Lee <mynameisjune111@gmail.com>


