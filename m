Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679219;
	b=B9wOEd8KZym6NC+4L6BK33oB596ZlhaWC/1WgGcmkdPNE4xhGHXqSNsLi2jLkk83hqYA
	 Jdikgq4VaBFn6JMpsUmDOQGWQPu/vH6Sn8FAqatKk6RkquI02ftGRoKYr79M/ZTvStIBI
	 W9JPoOz4x9/LfNPWgy5KwyOJ0AwWCK9GOZZkqOYXdzbtjxglrkWcwDSwVvo1nlKCLfBe7
	 7IweeNUajNurhoK9j7TR1a/iL8tpbqP71duPwxMCQWv3XFQapB9dXPlgWFwuLIcYs2DWw
	 gvSHqq0erXa8rfSYpOWXLmY08YA7Px8Me7sMpbM1QpkXMypmjScTD/wV96ko3ZQ8iPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jbpARixP/gYH1L8+5Fxz2VXNa55QYGJgdDU9YNMhNeQ=;
	b=0MAKu6TEufAKz5iIVWqmQQmFOGnwU8G319bctQW/Glpv30tutjiMLnIcL4T0ospDJRjV
	 6f1Ag1wo26KD+FRtt2HBhCxDvZrWWy3CoP5kVjfY2HHr6QebAAsjEtKQyjDnCQZ5UoZov
	 U+2sRxtrA9ipEakrvaVeSh1qbQ1Mo1uKIHkyyXVZPAsolxPeRNMY5axhDY5LTKXP65gJI
	 Ra+xt1JDUadzJd+OcvzNrjBtxsBrUhd9o9KwlGzqVqHa6dLCCnPO6OWW54q8Z5qLQ9TXj
	 HKBn+QuWZZ0Rn8o8JPzQsaH8eH4o6ufN7oZhlqZu4KRzOBsu1ds5ZuOANS9AdK5xB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Hx3oZjDJ;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A261606A680
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 21:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A261606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Hx3oZjDJ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-18818daa3e7so182409c88.0
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 13:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679218; x=1797284018; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jbpARixP/gYH1L8+5Fxz2VXNa55QYGJgdDU9YNMhNeQ=;
        b=Hx3oZjDJD8+kznQIK02DkmsDIjYOXz6Zs2+LEt7vRp9xfG1mMehw09rpfq1L05o6Yf
         WzO3AdxdvPuI4hXGqOlW1kvbQ5INDoGHZeBVzgH87Ywnf4p+w1Zge0FszZSPZ6ukWthY
         jCujWkek+1g/aPdvX7/9kQowDRFa4UoT88A5ftDfEEetL120slKIH+tqV/SQ/q51s215
         d1XnIdj3mboVVLWd7kIlBS3SnBmJEdwN3Of7mVzhQladyLyFiGUq8cYhVjIdanJM5Bxv
         pcSnE9oOqxjOsI0vd0Toypho/GBnJPAsfMKyowPYqhiVkAavfK9i+BCsxKw38J5MqTkP
         NEWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679218; x=1797284018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jbpARixP/gYH1L8+5Fxz2VXNa55QYGJgdDU9YNMhNeQ=;
        b=zlBwTBiFgRIAYSy0p1lbKu0KGghFph+/oGklR3VHZpc4pED9eWUvKAWiJjF86gGvE0
         JBcrqkSx9LnPMf4GLTCv+8Q60tGpfS8RhCVQXP0mAZf22rPvnQ+NJ2VLrAYnaJKQ+FJa
         Lf+LBHNiPg97zgtQHZyrcgKMGYwL0mtSwSEpV1B422mZPK3WvDBJPg1xszgbFcHb1Zfy
         kDTJ/IxriZEXtS86i0/sku8sAdcjxsAOCJfhjMEvN6F9FZKdAr+rTkF1UwLv2ZpssuP3
         a5jlfyh90KYfLumFruk5zwjLUqGq2Nv3FjYd+0n/Z5HBHr/QdaT9fFv7t47x1H69uKUq
         ZwoA==
X-Forwarded-Encrypted: i=1; AL+hErEZY0MqWNKWy2JEgX+DOtzFq5dc4fl4Gb6x91/6b9wqv5CLy6esX6YYHBrGYKle1pY8tpDgOQszZ3zoEHTgig==@lists.linux.dev
X-Gm-Message-State: APuU4Z+TN5lI9Qftj2X8P3m8zfA++FlXz5+F1CyDLUzdA6RsWqBQ3W3m
	MLtF5syGf/eX+jyl/XUrfKCXSP1P7vVSWXYdTYWJhFNXVJUp8zfewXc+aBC4jqCCxEfCA6pvTfQ
	/D0yhfVE=
X-Gm-Gg: AZFdTZe9IJE2eY2a1HYzEgPdJPiVOEpGAU5mjZOrwAHqFBciPap4vTp70GzvkCOEwNz
	KsFS8Nsp/rEOl+OY9tvIYaxICi0ZFaxL8UDj0+64TJMFXOE/WfGOA4YbCi/y8PTjjAPRamNyKh9
	inH/OxnIwtZTWoygeGvi4cTww0KliarSkoeOivpqWQGDe1XGKRoaMDs5EPkCt7qFhS6B5wd+dnv
	Y44H4VZTRiAWhfeHZ5Avy/gVy8JiB/cDBhwQ6i9+SKBcOm+8jnIb37KKZ0TrxE7SPb+wm4r1qiT
	FQjESyuc5ttTq/GF0XA47HFG0aa5IcL7mQ20oaRxTFCqbwjxBxpHi4ZcyCZm6ZOkQy0t5uteftO
	BgAhaViv9fEEbaOVOUPwT4nOBF7C31bdVQaPDFaGQPLOiibfWHQooBNwltKUnxVfVQ+vK3FKj/p
	DuF6Si/R2YBFdvWcTXSClcSamcaUSmKz9s2elYsv/ol8G30mDZUsHc0Rj+/DrZ2zmqW8fx+r2BW
	hD53/TmguREcxkI98LMNwJIecru5yxZ5Zt4O7/fhf3vtT1uZ+3SCWFoNRWyxzO/BjeIknhK1e4G
	7ONXsNRYynqf78ZEep1nYfXmkvs3Kw/cmdqRlntEYnUggidhis5Ps91ugn55gPLucDXIHSZWIs/
	YUl4nK9NIQ8KLAlgNlQmBoFclbzIONsc99fMN1Y+8byWR2gMZ
X-Received: by 2002:a05:701a:cc82:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b5f373d2cdmr723832c88.3.1796679218099;
        Mon, 07 Dec 2026 13:33:38 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:36 -0700
Subject: [PATCH 1/3] vhost-net: honor IOCB_NOWAIT for IOTLB message reads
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
Message-Id: <20261207-nowait-vhost-v1-1-229d49a6e670@kernel.dk>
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

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/net.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645..4662cf89d119 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -1398,6 +1398,7 @@ static int vhost_net_open(struct inode *inode, struct file *f)
 			vqs[VHOST_NET_VQ_RX]);
 
 	f->private_data = n;
+	f->f_mode |= FMODE_NOWAIT;
 	page_frag_cache_init(&n->pf_cache);
 
 	return 0;
@@ -1852,7 +1853,8 @@ static ssize_t vhost_net_chr_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	struct file *file = iocb->ki_filp;
 	struct vhost_net *n = file->private_data;
 	struct vhost_dev *dev = &n->dev;
-	int noblock = file->f_flags & O_NONBLOCK;
+	int noblock = file->f_flags & O_NONBLOCK ||
+		      iocb->ki_flags & IOCB_NOWAIT;
 
 	return vhost_chr_read_iter(dev, to, noblock);
 }

-- 
2.55.0

