Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679220;
	b=E+/+B34vwnZ93BRwfDyIg9xFRMrg3FO6JiC6F8X8Y1i9FPnHDk7SK9GPhH3x7SU2D8C5
	 SgFysDT3rBkkGsG6j301mYc1vhssWfN8h8J3OqSYszeypXScWy3BrSQU7MYaCbSSsZQdS
	 KqviZTS7L/Cj3CzuRMdlpJgZN6JJelQ59YgNRb/XcKRppgUXYV3gXVG1mpW6wpJC9UWtU
	 tUmFIdveDcItAnZDmQEmM3qG/Qyn6Nez1wbOxI5gsYuNHY6ArmfT7vG89Uk2dqrzdTSfp
	 5q7iyuG8/FA/9XlOfCSkppeRbEYdyVIBN1lvlfxl6YzyvpBlj2yv88xw7+9Mk+V5+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XBD0EIXmqAbzKRxBDAbe9TMX004j8UUyq9fh3u/KYUc=;
	b=0WVcTYRhYHM6Kcs0rqJIKej4qwzXHk+OOWIr+g8bjF43HvBf1pnDjrEwlcjqEX4GWRb4
	 GEQlxTkHjGoIg+8/pFtjpLsbiT4aJMBs/3GMpiQp2RznkxrDU7uFqke6U43D6PCnicNC4
	 TX6HAW6xLfFq4dO0xZVSTMTc9w57ciLsO+ULb23V5Z69+xBcapsPu4XWMN8yX9ELO2HUh
	 4+yBWV9+7JLNMsNQx3wPC6WMyI+Z5PoSx8z4IDLTT+sLqiH7QLVvAxwwcePm1q3PYFo73
	 9oOreP5IIaNg5YBYSCDg2Z1Zphb5oZvubHtG72vALho1YUc9EjxhYwy7WOKoCISOmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=w3aRHd+X;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2807C606A33E
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 21:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2807C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=w3aRHd+X
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so5061080c88.0
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 13:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679219; x=1797284019; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XBD0EIXmqAbzKRxBDAbe9TMX004j8UUyq9fh3u/KYUc=;
        b=w3aRHd+XPQlJwdy5HcunMZJFniKKIaFJIxVA11T9Qq2AnoCFOsqRkINkNThi2llNJP
         bTZ7fFSfLlBcOXTM7Lov/uYPHZ26qLOzlYcceZLGWjyMoq2oyTTVOo7XfzvC9rVHCiwq
         rAqomlFvCclfuSdsPRDFT+XP9PV66JOiKIuoKgV1tSmK0nAh4P3dKXtordytYFNHbjYd
         l6gl82etDmT4nR2iyzJbU8XGXR0fsRE71c+wTiCHUF/T/llrwIAi/j3IN4+x18DPP3p+
         IFonTiTEwv1ACdEn5aswKSV5YOeIDiUB28hHsMiTvFaJXgABLCBKf6FMEeh5i1G/7PWD
         OWqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679219; x=1797284019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBD0EIXmqAbzKRxBDAbe9TMX004j8UUyq9fh3u/KYUc=;
        b=ITUQ3Jh+eIL+F6ZsmgPRt+FJA6Df4Su87yytFK/zU+NPJQD3yxZ9HC+/3wXJdsYqIw
         nf0yQSAjCung4f9FIrLcZ1NP71L88J2bO0TyLUwOTyZJsaHdo/H/rrQbIp2qvHf2p4vu
         /SxC2PjJRsmckDlctfgG1DT5Z2eHk4OHBGpfDUPgXpOf5DYfh57pgWcxK7FAR7Pe0N8H
         yxy87jV7Ucp6cP0bLv1L1/CgfC7fRfD8nyDhGqEUCQeuTIou/sF6V0fEQ6vJaYWU9eio
         OsYJVGctYIB9J0zIICF2c9HE3ROSQAHNtkWUzE1MGENPewCY5FIrcIILj0+qMdxcJgeM
         H1WA==
X-Forwarded-Encrypted: i=1; AL+hErHHQYjSIdnphXOAGZCHsqtAl9LJ8v6Yp3xwor8nfohaEDLXHLjumTdjz2v2b+TA+xwIQo5B15ughRlcbf8eig==@lists.linux.dev
X-Gm-Message-State: APuU4Z+jQ5U0zR5PDrF4Jn1FXhARB7tMEcHWUYK9CUdJ8msJZkYlk/zQ
	TgUWCrg6Jvew8zoogK5gF1e0fDIoIQPuJzKAlyumrLfgJSaWL0k4+8IwC0hR2+ptPfo=
X-Gm-Gg: AZFdTZe5YL9r7Yzow7gLYQFakfI1eCxcM2iXOS1ZJ06/y4GCVrmEjERoHKkXhRUInkc
	PVQPEmXb2nLFjaFsHug/GbFs7yauYvoVmRNCrbZcDNIirR2IvvhEXFeD78VC6mFp0PZeuio6hHb
	14aiqmfp2rYIhVe6sZXVROHpFDYfQyJNqD0RBeF9Az/sifs5vJjk3IhRIBuUI2q547vGGljE4fW
	SW7UarhFo1oLDKjNZGGakFCFJgBBdaPNDAt7Id5dQDsTqhO25hhil0i1n4w2qUyuMgNkXpf9uUv
	IZySPbr+w2BfqudN51tHelqQnuP74WRyIDFz+HVS3mTN2FJayLtgko48ci2k4hKuJoN+3A1HSA4
	TCOd09pHh49aUioa590T3YDL8+kI3GV/5tyG6tssU0rg+vFF1sk8yO3BojtE0Yfa2uQIXuvTAZ6
	++r8IK3ZSx9scG5Wq385atCn4iUvu8tQZvR+e7vMrM9fVg59qH6vQMcSctmhtNxOdxRWidWTFs+
	P6UE5vSJqEoLNAlW6O9uqNIiakex19gvV/lhoZJactD40Bw/IAbVH7y20Eih2KYiMp4ZN8ubdUA
	W/5LkDn431M0c/8Bdn6vN1LWOZ8wQuBTrCMMhotgSSX5kGRzkSViRSfd+ZIugtimqLRQITE6rhH
	jB71QESpNDq2Yvi+MzPdZ/+OIVQEKN8vfN0NERgM2UDcWCbbn
X-Received: by 2002:a05:701a:ccda:10b0:1b5:9c35:13e with SMTP id a92af1059eb24-1b5d7109063mr10467706c88.33.1796679219091;
        Mon, 07 Dec 2026 13:33:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:37 -0700
Subject: [PATCH 2/3] vhost/vsock: honor IOCB_NOWAIT for IOTLB message reads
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-nowait-vhost-v1-2-229d49a6e670@kernel.dk>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
In-Reply-To: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and set
FMODE_NOWAIT on the device file so io_uring can attempt reads inline.

Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/vsock.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 88a310390eb0..9dde015322b6 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -748,6 +748,7 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
 		       VHOST_VSOCK_WEIGHT, true, NULL);
 
 	file->private_data = vsock;
+	file->f_mode |= FMODE_NOWAIT;
 	skb_queue_head_init(&vsock->send_pkt_queue);
 	vhost_work_init(&vsock->send_pkt_work, vhost_transport_send_pkt_work);
 	return 0;
@@ -995,7 +996,8 @@ static ssize_t vhost_vsock_chr_read_iter(struct kiocb *iocb, struct iov_iter *to
 	struct file *file = iocb->ki_filp;
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
-	int noblock = file->f_flags & O_NONBLOCK;
+	int noblock = file->f_flags & O_NONBLOCK ||
+		      iocb->ki_flags & IOCB_NOWAIT;
 
 	return vhost_chr_read_iter(dev, to, noblock);
 }

-- 
2.55.0

