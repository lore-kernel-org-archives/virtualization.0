Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037918;
	b=a1g5aHTJZibFF0zId7iVwyfBgvdRwD3bVhs9Un9yK1GPTbEeSY+Chj+GOKvlUQm/4Ti6
	 Xa0094MGC91R/Wl8iVRbr0BiLiUTQYWfPVSFg8XBSiKQAughDbU9/3DnvIWd+DcMKJkPs
	 pHxv0ablR9BA5m4gJcXbLFNh2KoQOxoy0M9Y/Jt91qScI/Bd0kJVktcevkJBpjUOaXoL8
	 SNwuD8xpnhk9aGPKOgELC/lNg+GjSDPzwK60TkEGpZAoNaJ5k0Lpqf9ySFvCOJEIVZOkt
	 VwtolkrKf+MOhQ/99ZyB57+Q1HSn0/o9hVqXdkkwMy6KfQlw4betbz5DaBbwSa4Tw+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q38diJfz4O6CUVA5+U1VCpKwO2pP1Ma5LzCERuEKS00=;
	b=Qs0wRzQE7sYAcI87veB8G+srV0pDhDb794gyH1Ukc/RtTk18TYPQlIgHRfO0wgLUyy8I
	 bmtlXl5Ama82k5a6jjDWfg2G7TQPVLUZ7ftdu0xrXACXGzkT3OfxfGNZGlBaPMhgATzxP
	 pCVMx5t4jwR08v9TbWQywdV/1/2FGopNj7sl0VPwzmyOYVKOQXIPDqB/dFITUZHRk3ukC
	 TDk7C1n9+8WVUdMeN86gqMQ+qBvEhK3oJ0Yud9nn34lnggredAYyp8Le3bJNeMojltzo/
	 tuBNLIKC7wYyYVxrbwCMiI3xFaJWq/kL+XhHDbK5M49KzfnR++yUR8B4LvQQ6LIuKsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4zW7u4Y;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9C8606A32D
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 01:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4zW7u4Y
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862b98b2e47so773148a34.2
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 17:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037917; x=1797642717; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q38diJfz4O6CUVA5+U1VCpKwO2pP1Ma5LzCERuEKS00=;
        b=B4zW7u4Y/sWlypjSokuE65dYDHiNnZ46KzA1Rc6M19xmCfqWTDSezS4LwlMnG7bHc4
         2lK1oTqGZTrTUSuOVZf/Y2lgo/B8qeytwyM1N48Ey99cKX+EyJBH1Nt2eG9/7VcElw/O
         uxeeONwsRzXMFBWI7CPfjv6ESJXoFsG1dI+oPW03BWvQOYv1y+omEXfLMpps7ZmEZKbU
         7MrxZOY+bW4tw/Kzd5Z3XQ7kL3cmdXAI/Y2JjLwVmeeLqTVLZjoGqwHj8/1fTPvUurpc
         kT27NK26PujaDrn9iIDDRHX4PbuLJqsuCkqOZUYOkg7SNNjmTkH9SlcUqsb2f0+sEzAs
         RBBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037917; x=1797642717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q38diJfz4O6CUVA5+U1VCpKwO2pP1Ma5LzCERuEKS00=;
        b=qjYOvoRS0bDuDR1UOaTnj10nRuMkbqcHAZSoxBQHMX8RZZKPj9Ml0ewUy0GuZRwweE
         HtgJcukekvEwkD7js8iTIJ74DKUb5HzAJfszbD3ZV+zexuUlunhQYTUHvZLecjVW4At8
         PpHeiG3hWl545kLe1fOQXpIspu2PT79gkaKV0yRc7s50LuGE/CxZ9NRpGF/TbKtjZxKc
         ukTWj5kjApdVs4rZzyCbrVd6xBlq5HfI8ev3EsYrmENuautm4XnplGcv77I2KQKOOoOQ
         h4w3hNlE+sVEBib0IRckRiDkdnlq+3wRChwB37Xt7QyTdsP9VSFyUjeSGnCHGM0YdRRv
         TZSQ==
X-Forwarded-Encrypted: i=1; AL+hErFzxBX705iX/lrjGTiKrTM50MrjsTCI0V603bpRHodJqchdna3V5hlyp3En3DW6FTkHViFGXXYYCIkVBAmm0Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Yo5CAKt4s2VuAqJ2cAFl+ucm9mI5AkB3TTrHn2AJ/NaGmLf1U
	3aKXNWaXNpZMWqaBwdNaW0s4M5OUkr6dc6OV8cdFQeN7wMHMfBhS+Co1
X-Gm-Gg: AZFdTZeAs4DJq91kfXqagTYtyL+C57AEe5xqthon7/NNJgG13kY85qGNlJJbLUGXU/h
	QWL1TcQgNAIahyACbVYXgUYj7V+F3VXPijru/umGCg/oquGy1sSZbOsTdTj0xPMJG8TfSv+7dy7
	1VIJ6cUzdRdiZUR6R88AZdjgumLJYhGnqE06TTkh8LwZr5OQo5Seiqp+5SXjA+qLAqejApN352P
	snOmyC+KEGblRbvrgzfyOM5PnMwn/SDLI6hkLhZ6wz3Tern6r0vBECaNMZIOW3bg9V9jZf01j3K
	BnLoGTi9grv2+tqDiDu1+CmXJbygOvi7AVpVlHkJ+gCWR7CfFws8WSYUgKz9dsHt/iDepg/7VTu
	u0yr3H6/mfB93EgBejBPyysFRHZrKTdM/9hXbg4NVQ+nwuCxBkipUKZzHRK1LoxsyATKt8x1b9E
	4ICuYZrM8K5DA07R+LYIBRHzdoins3vRdCtvmpF+7aMgQ33H8RXlqLXQKEiq8BDcvzKTP1Imgde
	SIXs+YvbDnvecTfWH7iPsbyVdXhzQrHVk8QGXN4guqO/tH35BSWdY0fdtP7lMdzVvcCI6m+SEpF
	1aDy7kiy6chI1QfteFvrjS9pxxMy5eA3NSfBPVqvB6Aj4a1U5ozzHrxH8NwHZ4G8L5k1TXFZuJf
	Ip0f24nX+HnQ0+tr+RBdyQ9zrD5ioqy1r+RXTwVUsW8memEjUW8hZI+gTvpj2pL6uw8o=
X-Received: by 2002:a05:6830:25c6:b0:862:c6cb:2e09 with SMTP id 46e09a7af769-8646f72d3e3mr459884a34.13.1797037916929;
        Fri, 11 Dec 2026 17:11:56 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd967e4sm221223a34.20.2026.12.11.17.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:11:56 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Joonho Lee <mynameisjune111@gmail.com>,
	linux-sound@vger.kernel.org,
	virtualization@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: virtio: cancel control messages after resetting the device
Date: Sat, 12 Dec 2026 01:11:49 +0000
Message-ID: <20261212011154.759806-2-oss.patchbox@gmail.com>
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

virtsnd_remove() and virtsnd_freeze() cancel the pending control
messages before resetting the device. Canceling drops the queue's
reference, so a waiter can free a message the device still owns. When
the device completes it before the reset, virtsnd_ctl_notify_cb() uses
the freed message. Cancel the messages after the reset, when the device
can no longer complete them.

Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
Fixes: 575483e90a32 ("ALSA: virtio: introduce device suspend/resume support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on sound.git for-linus b4b83f473002 in a QEMU/KVM guest with
KASAN and virtio-sound-pci; a local, test-only QEMU change answered
control requests 300 ms late. With PCM hw_params in flight, unbinding
the driver, or s2idle with pm_test=devices plus a test-only sleep
before the reset, gave without this patch (3/3 each):

  BUG: KASAN: slab-use-after-free in virtsnd_ctl_notify_cb+0x1e6/0x260

With it there was no report (3/3 each).

Joonho Lee's series ("ALSA: virtio: Retain queued messages through
device reset", v34) also fixes this as part of a larger rework. This
patch is only the minimal change, in case that helps for stable.

 sound/virtio/virtio_card.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/virtio/virtio_card.c b/sound/virtio/virtio_card.c
index 06eefe612f4d..8932d327e7fa 100644
--- a/sound/virtio/virtio_card.c
+++ b/sound/virtio/virtio_card.c
@@ -349,12 +349,12 @@ static void virtsnd_remove(struct virtio_device *vdev)
 	unsigned int i;
 
 	virtsnd_disable_event_vq(snd);
-	virtsnd_ctl_msg_cancel_all(snd);
 
 	if (snd->card)
 		snd_card_free(snd->card);
 
 	virtio_reset_device(vdev);
+	virtsnd_ctl_msg_cancel_all(snd);
 	vdev->config->del_vqs(vdev);
 
 	for (i = 0; snd->substreams && i < snd->nsubstreams; ++i) {
@@ -381,9 +381,9 @@ static int virtsnd_freeze(struct virtio_device *vdev)
 	unsigned int i;
 
 	virtsnd_disable_event_vq(snd);
-	virtsnd_ctl_msg_cancel_all(snd);
 
 	virtio_reset_device(vdev);
+	virtsnd_ctl_msg_cancel_all(snd);
 	vdev->config->del_vqs(vdev);
 
 	for (i = 0; i < snd->nsubstreams; ++i)

base-commit: b4b83f47300256700a727bf3a5fc3b18fa42ae87
-- 
2.56.1

