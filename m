Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082952;
	b=X7csoHuSgSpBemU7s1nKKjPv450OkJB6AfhcbNGZZv++0bKfaNQc8hhAJOB/Bfe/D6H6
	 DsPcD5gTqQvAvywdBjREllTp6N6nKQs1gHPXj10XweoJqXm4AL47HhnJVLTFgjGvZrVj5
	 G07RA16YvqDHF/XbWG1UOkpgDiDI/pq0JjPx1UkL4aT3HLiHu12Ni3RnPNliICQ5ZauNm
	 BrxuM40xK+uQhYRSqDJBnR979/xI8qVGsxjn8eRBZokdkjspxQCN92VsrB4FEoD8ghWkm
	 WHNRS812GCO7JkA/VUKUL+W+Obt7Oe7/+Lpixd2LiCtec5xDoMnqeP2PKNy6dL/ODDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082952;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=iLHSv14usyryjy7TlaRyL0QG8bmWL4qyc675IXHyAu8=;
	b=DEcj/seTlr1zjkS7WTZ1Vbbj7m79My4ux0LmcHcQVOCKni/R6AgdEJi+iNMHnDU0eRq4
	 Bj7TYmVkaKYIN7FNeToYgGSzVWYBdk0l1ehzewOKslZaKd7OYSKhAv8PlO8gckyE1yaVT
	 bhoy5NULaQUCmvGdgsbByOgk1QSHQ1/pExA+p9kXfkiHEFXiETtE7T8yBxRYt6/C6RFwB
	 NOG2BzCvMdWzRWGqSXTTscYLlkQ8+c8wG3Z4XAc4BHLCG9cnM0A0EDhl2cg3nGE/L14GZ
	 OfKESC4LfaKBSIeRPpqW/Esa+/f9lfgu/poJSTZ58efhjV60naEcVfhw4jA4Kb5iUNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOzqblyT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDC7606A31D;
	Sat, 12 Dec 2026 13:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOzqblyT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082952;
	b=a1RdFOQQ1FmMqMseEdT4e+PYpkFw9skWpDfy5GI4NN6tV7Knb2c0r1BGEVBTCIegwTZf
	 YFvMNiyw17OQPM7AAhSq2U7+0I1PoRjB+jh29mTkJJSzIFI/p7lZI6Xd2Ht3mvmj3R0Ad
	 lXBu9nN/mJW5VvwsEG4GpBw2lwONOhmQBO3FkmGN1c4KV+Kr8DOndzJhy7e22eOaLGDx0
	 D3WiUnco5IgzGSabnI01nAmSe6P3nDU6cUi5FxHw2pXLXJp8llAE3iQrxwpsh2Yps3Og1
	 bI1qre+XAdhV0la2h8UjkWe/RYhuVrs7Uq9omt8FO7k33oVDmT1pUrCicgvJcS2rmtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082952;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=iLHSv14usyryjy7TlaRyL0QG8bmWL4qyc675IXHyAu8=;
	b=eP+N8VuoMvt4Y81IBjjZYigOF7NbPjmUzvy5EQdhGv8oDIBkKNUPW8TphFX7FhcdhblC
	 DuxaJJ4OKXtk1rIx6JSe13egTvDNNDcRDOiQ9TAwVJ4nIhcKPt5ftY5YRzEIj5Wcs9bJS
	 KT19COOq0lDKuGkvdmKa5IVnU6PsbrT43/HdqG1ewcF8YThULVUPPRJGk0oRLYVugX2ID
	 40pnq5D0aO0UEYzqYHr7kWHxACRTWfhbiSrwlTueOR5XjwjIlHp0taEy7Nm2D3x4qhqBl
	 9fYQOHeEG+H85BlcG2GtfibjtLZNPL5KHfQy7PldKN0RaZuFn+p9ERag41pk9Zz643Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2A7C1F01562;
	Sat, 12 Dec 2026 13:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082952;
	bh=iLHSv14usyryjy7TlaRyL0QG8bmWL4qyc675IXHyAu8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hOzqblyT0L3bjNBvkj+nGtTzU/xTVliAxHoIMgtTqPqObLd3rxy6WhDAbOOXZEO/m
	 hn4JTxsnIbarOLQ9MuCthDG5emYYn0CPhMZwWitJgOGRx/9zavwFEQuOQTQ4NL/50y
	 6CgY2VGxeZfUHMNpLucm1snJBdfJNumNSIenWW3WMNB8OdfPDONvh/K6nVgRyJQQTW
	 gX9f9Gw9JrPRtf7SKaWKlg2wi4eWIbFGmPjsbqagCgb1YD/68LM4RNzrTLBQ5p9oB9
	 joViqzpqsDdgWUAiHg/JdYD3MZPMCq/TZ9tReXR5vUA8CXQ3bLEdbYs+yc6xA0kJEM
	 T5I85gs8vZeUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 32AFC52E97;
	Sat, 12 Dec 2026 13:42:31 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Subject: [PATCH v35 00/16] ALSA: virtio: preserve PCM progress
Date: Sat, 12 Dec 2026 22:42:09 +0900
Message-Id: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XOwU4DIRQF0F9pWPsa4IEzdOV/GBfAvHYwLRiYk
 jbN/HuhLjRxoS7fzeVwb6xQDlTYbnNjmWooIcV2oH7aMD/beCAIUwuY5PJZCIGwDxeoIS8hQYk
 TZPKpUr62PNojKC6sGp3WOIysGR+Z2oPHB69vn3c5u3fyS0d7w9lC4LKNfu5RSeem7lOGSJelF
 +ZQlpSvj4kVZZf+uqbVgYMio81gCIX0L4eTDcetTyfW51TE/3nYPIHWoLKTJk8/PPXlST786qn
 mjcI47ZA7qc13b13XO/XX3g2gAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082948; l=4887;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=T6S+kRj1GPeNSOqeXqwRzSWnQEcvCNFWBRN2TgHAd0g=;
 b=w7+OnSWvzgnJ5TkU7AUZ4ULYBFd4DmTwZB1MNCEgZybrAwAoLJjh/6AzChqYtQzssZJoL96IO
 Lq1jwrncrQcC1lVy1wJpKEDZKJkZok1HDhVP75KIPBTZDFKH1nLxsl5
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com

This revision rebases v34 on sound.git for-next at
efcfa2959d6236d42e12f37349d456c92d97c15e, including Yuho Choi's
reset-before-cancel change. It keeps the queue lifetime work around that
ordering and folds the confirmed v34 review fixes into their introducing
patches.

Patches 1-3 add the ALSA core helpers for partial progress and RESET.
Patches 4-9 handle virtio-snd PCM and control request ownership. Patches
10-12 implement staged capture and keep RELEASE/reprepare on PAUSE as an
opt-in option. Patches 13-16 handle playback progress and late control
replies. The period-work priority change is left out after loaded QEMU
runs showed no stable benefit.

The new capture path gives a stream with no RX request a turn on a small
shared virtqueue and starts a new empty-completion window after native
PAUSE. It uses request-owned DMA pages. Playback RESET returns -EBUSY
while TX still owns buffer pages; userspace can retry when TX completes.
The previous path returned success and the next write hit XRUN in the
forced QEMU test.

All 16 patches apply and build in order on the stated base with ARM64
W=1 for ALSA core, OSS and virtio-snd. The final-tree ARM64 QEMU Image
passed 14 normal-IRQ cases covering 2/3 capture streams, RW/MMAP,
late START, STOP/reopen and full-ring reads. After native PAUSE, the
first new empty RX completion is accepted despite old in-flight audio;
a later empty completion after new audio reports XRUN. KASAN and lockdep
cover timeout, unbind/rebind and 60-second PM freeze/restore. A kprobe
read a late PCM_INFO response SG after its caller returned -ETIMEDOUT;
playback and capture recovered without a KASAN report.

With VZ and the built-in microphone, 70-second RW and MMAP recordings
and their three-second reopens contained nonzero audio in each of the
73 measured seconds. Two earlier MMAP runs ended without a reopen result;
five paired v34/v35 quick runs each passed, leaving the cause unclear.
On VZ, native PAUSE resume failed in both v34 and this revision (MMAP
stalled; RW returned -EIO). The opt-in PAUSE path passed its short test.
In an AirPods run, macOS reported loss of the Bluetooth input route
during recording.

The QEMU tests use synthetic audio. Real NOMMU and noncoherent DMA
hardware and 32-bit jiffies wrap remain untested. ALSA core's linked
playback DRAIN START-error return/rollback policy is a separate issue.

AI coding assistants helped with analysis, patch assembly and test
harnesses.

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
      ALSA: virtio: bound control message timeouts
      ALSA: virtio: use request-owned capture and serialize recovery
      ALSA: virtio: add opt-in capture pause by release and reprepare
      docs: describe virtio-sound capture options
      ALSA: virtio: reject invalid playback completions
      ALSA: pcm: add an explicit application pointer to indirect playback transfer
      ALSA: virtio: preserve playback progress across pause and buffer access
      ALSA: virtio: settle PCM control state from late replies

 Documentation/admin-guide/kernel-parameters.txt |   14 +
 Documentation/sound/alsa-configuration.rst      |   37 +
 include/sound/pcm-indirect.h                    |   24 +-
 include/sound/pcm.h                             |   34 +-
 sound/core/oss/pcm_oss.c                        |    2 +-
 sound/core/pcm.c                                |    3 +-
 sound/core/pcm_lib.c                            |   74 +-
 sound/core/pcm_native.c                         |   68 +-
 sound/virtio/virtio_card.c                      |  173 +-
 sound/virtio/virtio_card.h                      |   16 +
 sound/virtio/virtio_ctl_msg.c                   |  461 ++++-
 sound/virtio/virtio_ctl_msg.h                   |   41 +-
 sound/virtio/virtio_kctl.c                      |  109 +-
 sound/virtio/virtio_pcm.c                       |  110 +-
 sound/virtio/virtio_pcm.h                       |  197 +-
 sound/virtio/virtio_pcm_msg.c                   | 1012 +++++++++-
 sound/virtio/virtio_pcm_ops.c                   | 2258 +++++++++++++++++++++--
 17 files changed, 4268 insertions(+), 365 deletions(-)
---
base-commit: efcfa2959d6236d42e12f37349d456c92d97c15e
change-id: 20261113-fix-virtio-snd-recovery-final-401a48b55378

Best regards,
--  
Joonho Lee <mynameisjune111@gmail.com>


