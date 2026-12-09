Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841359;
	b=waHwa2nluAs/mzkWcJAG7PayI3ei7ectjI+oHjivJSsZrzN11JVcRRKfH1qDbinz51Tx
	 44aC8O+XQ7aJzdONMR0D7TTqwwYnv8VuVPqqdiTbit8mWKbpTEGcoPGCLNsEPL1dbpwfL
	 4wfLkRh0bWRfEbpy6zP5zxogl7Qms4RSbORVUSZjmiDZqOVdfajCoWFoBM/FWTZu5R23q
	 evmVcaFLmUOaWzpUagUfdkM7zbFQyw9wbYw1QNxcTQ3xgsgOBzounUiYVlr3OyjS/G6V9
	 pPJGDJd6YrOQNhzZR5BA/ZXC91VqCc33vSaGIJVasiNl4NxZJHpBwb/HHWlYbHwrQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0Fd0qNS+pQFsdMyCS5PTI8fKEjhN70nTL6iM3gD25GA=;
	b=G6QNmLp22zfCDsSZYjqNhiB6mrfCcnxz3TQmEhQY9RdSx1lqBunAGZmpKfHoU3QtNREG
	 YHxJ8UBzBQFtZ7kkJSnWy64ynE9cZgTVd8vpA1jlgA/1cFZk03TnVYoeb4YB53H30C9kS
	 mwKJzUXztosFJ34vB8eVtEz8H08nn5e6J/+Jcbye/wWqT9k7bvSrdWm1CJ2OXYftlx+Ck
	 oqmsCz73SEZ03mhOak2OuRhbea2vVpu05h/CMC2EzRBNIA9X/tKoMr4y3k2uhCw+gqLhz
	 j+djG6LbuR7M/fv0dKupsmxrMaBwwhWS8pc/sgeP3Yso1ZM30KPfXcbfIzvqb1RKXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oJMEWNN8;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D447606A32F
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 18:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D447606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oJMEWNN8
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4a77761ff8aso821353fac.2
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 10:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841358; x=1797446158; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Fd0qNS+pQFsdMyCS5PTI8fKEjhN70nTL6iM3gD25GA=;
        b=oJMEWNN8XE3VEFZNxBp1cGMFA4J/pQvtxfilas8/4SxDV3QTad43bDwpwlgB+FNzXA
         6Idk3Mowx5G6lj4hO1xCX0ulGK3q6vZOhfwhA6O/XKEeksygUtngmM6j2R1+RSjntndS
         mDtYafRgebMAI4SD4/XUYg5b7cqbDgVm/hpNOY6jzrG7qxKS3cBdqjnfhpA9OuP3Jz4i
         NKqvwFaFU0h29B3Rfame2sZC6epb3bOdL8z1UvfmN95xs8u2XdR8WpY99PsK3RZtaRNW
         pwdMKOekBF88+YVtbQpoQHDl3DfDMDy0YfX22yGXsBoa8/TYyTPvp+EJcApH+rbQQqsc
         WzZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841358; x=1797446158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Fd0qNS+pQFsdMyCS5PTI8fKEjhN70nTL6iM3gD25GA=;
        b=GmQ1k+jAX93rOVyDKPua5jiaYuydHJerJsyXIJy1WGoQbSdWs6n0IaKB3Ob3wb+nR7
         yFZDucXAenzmSvFuxWvz7V70z2l7qbBj+Oze6HFS9cLqlZhpMofdy+cjc5Uq3CBdtA/S
         n0iFrDci/LmzrqYJkp2Jh5rEXcEiDzfy+vHiDhLfZAYFw3dhYZvlfzoGGRim75tpD2CB
         MXzaF7N9+3q18tiKA6d2MQVTxAgGPkHUKDRnIpgce6ev1Fh15mIXI+TKl8gu3pohRnd3
         cgqsgnFdvT3TnXzVQ3LR3NQA/3Fa9pdYKBey9zAzW4d9QQfd0xuE5S8+16zHx1Jx1iF0
         FJ3A==
X-Forwarded-Encrypted: i=1; AL+hErF2aiq+dOZKYxxHoHzyTp+r4fT4mvxclsKPFXVNOJ/oF0Wa3UiRTGxkwoJ994Q5t/Mh4L3qoqqUaRO3L8cVBg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8oJF8+n0tnu7NnPkKyY8BAsV0b8xcc1ogeXhWn234iMRoX6VD7
	twrpOsEmAFwP2tDxPCtyB3FuiwHq+FQUIUvF898FJpypg7gAOpOpSLx5ZBL4uQwBtag=
X-Gm-Gg: AZFdTZfJNBfeFFneHi7F7DNRlkOtnExC4ClKDAqur8CNGaqSiw+lEd3elfYCAX9hcl/
	6FFZgIyj9kZtFAI7Yo3v98qD4v156Q9KvtB2jGsd3k9irQOSqhbl79PKbccS889uOrKWk5pC7aq
	4rSiaRcy6OEuhW4Uh9ppwLEqLwo615FUHkI0YYPmAAF/3iQGbywQUuU793JjTU0K+i+oBT2Nftp
	feDQbhZK0xHg++X/WsEux5dBPvilBJjZqGVZTc/yyau5KqxRWXPmHvZRJgPJRtLJ5cDOH6ywfQA
	p/OoCujUwusznzDonpV7vDYs0+8jXldrS/CpdULfsYLAab6sYMymT0Tra/a2wwBWQFjSmkjYYoO
	iHSDgulkyj2ZjZlJXx7uOOY2WxFTlKAPyg+SdfdMQDmNZk9ZEUIyNlTjdF2ZdKQsDA4MZ+YiOrD
	5EyM6x+hbFSAxPlIi4Br1urG+8L25PwXqk0XhG2J4GhQPERFHf09WyieZfiYz7latQvLhYWVVz0
	G4se5Tvebj74fg5ChLGjtwrcR4JErdILFYJ/YLUpBEGvPjUzf0VlGFBstlfSB8+V3nnTt3dT5Az
	JMjQtd5dZCQFx9iHCK4SeZ8tENPoK4tPzIFEOBwMWuPnpda51tLGuUrGJbdSGOmDLpVONutzXN3
	bcD19bIYizHqMQgmRNM45n4XnOuJEtS0gMpowWssCak6Cra8=
X-Received: by 2002:a05:6808:14ca:b0:573:b33c:1e6a with SMTP id 5614622812f47-57f93e39b58mr2948444b6e.12.1796841358026;
        Wed, 09 Dec 2026 10:35:58 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:51 -0700
Subject: [PATCH v2 3/5] vhost-net: honor IOCB_NOWAIT for IOTLB messages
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
Message-Id: <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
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

Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
don't wait for the device and vq locks when writing one. Set
FMODE_NOWAIT on the device file so io_uring can attempt both inline.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 8612f050185d..93b5fa34dd48 100644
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
@@ -1864,7 +1866,7 @@ static ssize_t vhost_net_chr_write_iter(struct kiocb *iocb,
 	struct vhost_net *n = file->private_data;
 	struct vhost_dev *dev = &n->dev;
 
-	return vhost_chr_write_iter(dev, from, false);
+	return vhost_chr_write_iter(dev, from, iocb->ki_flags & IOCB_NOWAIT);
 }
 
 static __poll_t vhost_net_chr_poll(struct file *file, poll_table *wait)

-- 
2.55.0

