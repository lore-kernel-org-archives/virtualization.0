Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679222;
	b=WyHw3Mze8BUgAoyqa1hHKXlUzz7SryDOqzKYkARUjfLKdlRiq0Kg47ALrT2W68cCjXK3
	 xiHMIRZniXJyZGkckWKxrDHHOzTYFFsr9IVAy1AyFrA8VfYnPK60aVJl+KYN6sKx3HKkz
	 DhqneqWopoULOG9Vpq09H1etyA0AjdaIZ+bdtauaJ4hsJ/k44Kvh+qs1L95MthJjlQ2hZ
	 cXqY/sPeZ7vnYCHYu+wjgSj3KFDR4PNuYNmvtQ9uBCWctHd7Yg5yjlonDt2oeMxSYv2gU
	 f7CtyMm0kbHIKHn/yGitYCQV+tE5n6OiL2qWSFLqzjHzVhXAtIg5myd01HdGC+pbIUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FEOAvm3SLb9Wc7NTMtxo1troSgxlwcVyAdVt7zRJn5A=;
	b=qkVCmDGapQHpG+ccEt6IuqQcvHWr1Nr2oQhBb0jnFGobRDcbJToo5c8+VMYxv+y12x2K
	 zKvtWrIFwm+dTo6BIgD2rUmVpF5SPPJ428zBwzVMtRlxSVy6a2qrGEp51euWrlNwONY47
	 kURjF9MGFqHOwUHlayNLZ1VgJYFKu9dIb40vRXFD+SFfZG2fsRaITYAMHplL81exM0oeJ
	 g6fGgrxDDUTZ1R69aFpPUqTq9JH+yVHsj3gEt/oko/86RM+pAH19raQB1hXuLUyAvpSgm
	 9JRj3YD4k30w2+Cg0V9al5T0kzXJmZPrzc5YxIwq/nbxUYqDS+xTULnK64rUpIpiWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T2xZqJ0E;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BE8606A334
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 21:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BE8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T2xZqJ0E
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6354140c88.1
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 13:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679221; x=1797284021; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FEOAvm3SLb9Wc7NTMtxo1troSgxlwcVyAdVt7zRJn5A=;
        b=T2xZqJ0EBpCM8uM1oUGXdwTDNdA89P2SS9PkM7hJ4GIg7ESeu9mWo7oCmcOlp4/qJd
         /hTj/ihqPRRTQtUL+PSdISaheJNw0U4EM61BTKWurRxuKbMlI+IOKsYmQWoE6bu1jNym
         4LHmAQYyOmLErQ2r7tPO6lrsHVJhNsP3ULiQiOSbZTlfPDO+tXEZIDU8PNqoD4pF64fJ
         r+r42CWKFC/X7n/jFGCrZhdsoo6snFyQerFtR5I54eD6UZHMwOZKY45TMR/+xQTN4WJr
         7RTOKlXjSrcrnyd/4/B7NX/ubJH5iCfo1TSicyuZS20D1CNqigM7jysnARMEoMw6tT0P
         AnTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679221; x=1797284021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEOAvm3SLb9Wc7NTMtxo1troSgxlwcVyAdVt7zRJn5A=;
        b=AKWijHf5wO3JnSLaqFNy8/FmF7b5B5NBjgiwCcmii6Elsi0bbenlWP1VjHLxasa3A9
         dvBF7XXP2M8Z6FtRgKx/mwsP1Pf80WriDPZpr5hsgwNyXnI3uwrGaV8hnx9U9kknD+C2
         kbPyveXqwDOL9vIbA0u8jj+PxAZMK+bzE0O2p8ndDMvfEW/Uo+I06WPTbM4PaV7n27VT
         +GPE8WcYwi3nr7Bfsd+wJDIQWpJ1D/Z+dbDLdtc68eKqCzyufQHA4zFH7Eo7KOw1Qfgc
         j50nUJtltQKDdypC45kvuDwflcZ4XZsGUGzpy/HkPycEJy98fJWMMSASuqhuf3e/8rPK
         +glg==
X-Forwarded-Encrypted: i=1; AL+hErHrB8Sv/NPPkZE3BcuW+KfD6DJp8AsBHbzersjaGrgUdTCYA4CFbas1k49IiMHDS3p05kytK9qhgBZ2c+erZg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/I8tZijrtJG/9Y4zHQikFylq5Yfb5j+0KzXsNE6K0NNSAp/sud
	HNMxFMBdvmepbqjFgizOaNIF6wvEEN7empO6h5Jaf7vBFqjXnutoxMl4BbMzoHwTLXY=
X-Gm-Gg: AZFdTZciCI37EKM738DR6zgbgSdd1NrScDrJis2ntp0FVXVHFaAhJGd6urpexgjzM0p
	rs26cP0Ur6q49p56vCcxYr7hQQcg177D+wRX8nNImUV26j8SoAhKrXnp3ELah4BOawBJrcyEZ7p
	vbSqlvy21OTCfXKr0rpMSdP53le7OS5iu4QDHPXD/CuF+g5xiyaqASn9z3yqleSFDlwWXAq/k5Y
	1U5BsdoJuL61gLeIXvtkXENi8WYV0DDN/E5AdXF9NoXcFkgJtJZtSKccCE4Z25seUec6OKOwWIW
	AyzbEG4sb4i44SsUtVE4rFo/6lzmpm4E9QDeOIXcCBRpQoqOSjW/hCGhVB2bSk2UJVer1vGfPWd
	AKH+9WkrMxrP99FNTrZLNe2y4Q5gs1GBR/miZSk8V69mvtZ/xCoi07exdF9qMHRZ5uvv9V5+CsD
	8eGtjJPNFaKiDrtikHscdgl4vfBf4bYS+4ulzAiSNpUR0RVKZxV06LM1iR3uUBBZmHC6jMhz8LC
	ggFeuvGwtUyt/T/saIccz5BYQX5YWTeiyyNUU4RdIkLEKLNpWjo3c52hfxq6qkys0cFDbGZwd2n
	JDjimp7cWWfd4KncvBrwpHDZmOB9zNIC4D3fd2/Y6RvX90oCi2n5hoTi47lTmZHgyBc1OaaCHyn
	14lzqV8EJLL9BxmDzMxTyJAmMkiy8x87AiemDaKS2dzNoeI3K
X-Received: by 2002:a05:7022:e1c:b0:1b5:10cf:c458 with SMTP id a92af1059eb24-1b5d70ee410mr18305685c88.23.1796679220798;
        Mon, 07 Dec 2026 13:33:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:39 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:38 -0700
Subject: [PATCH 3/3] vduse: honor IOCB_NOWAIT when reading requests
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
Message-Id: <20261207-nowait-vhost-v1-3-229d49a6e670@kernel.dk>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
In-Reply-To: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, virtualization@lists.linux.dev
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK when waiting for a request, and set
FMODE_NOWAIT on the device file so io_uring can attempt reads inline.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: virtualization@lists.linux.dev
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vdpa/vdpa_user/vduse_dev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/vduse_dev.c
index f953353b50b4..69eac26a84ca 100644
--- a/drivers/vdpa/vdpa_user/vduse_dev.c
+++ b/drivers/vdpa/vdpa_user/vduse_dev.c
@@ -389,7 +389,8 @@ static ssize_t vduse_dev_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			break;
 		spin_unlock(&dev->msg_lock);
 
-		if (file->f_flags & O_NONBLOCK)
+		if (file->f_flags & O_NONBLOCK ||
+		    iocb->ki_flags & IOCB_NOWAIT)
 			return -EAGAIN;
 
 		ret = wait_event_interruptible_exclusive(dev->waitq,
@@ -1929,6 +1930,7 @@ static int vduse_dev_open(struct inode *inode, struct file *file)
 	ret = 0;
 	dev->connected = true;
 	file->private_data = dev;
+	file->f_mode |= FMODE_NOWAIT;
 unlock:
 	mutex_unlock(&dev->lock);
 	mutex_unlock(&vduse_lock);

-- 
2.55.0

