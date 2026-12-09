Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841364;
	b=0bDNaRehB495mqIXPp564kicjKPVT+vmvThB/Ev6OxZcpzLPKKYDgg8rOtrkMeHj/Mnu
	 87uiMx7aLwETro5FhC3jcFYIKXeUCZFDQvni/onw9TNyQ8Pgu7CRGpW/sdQJYkKSvRWMr
	 UQP9N6Fa/gW4ZXNmzUKI/D6cLkxun5Dzfjy3PADT8B0/rWaVRxgTcpkzXF/ZtkYIVIlW7
	 aEkcqlvdBC64e9XqcAAIfrOGhN1NLid6sKDBBgWYpI6UwA5PgYkMS2mra/sInLI4scaVR
	 5KKqnXcu5CK7hSjxetprXdBhIuipqYiaA8ckKc11UIUCcL567anYmGKHQ6KDanRWGqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FEOAvm3SLb9Wc7NTMtxo1troSgxlwcVyAdVt7zRJn5A=;
	b=XeH51iSMlC2ZrSPtBSC/vGdnaIQWdGX8rQ/fuB8WiWKUkM1Dh4GBcrISUAHui8lJGwqg
	 iTamDHVKPky8VKRtyR8++Q26IvUvDQtM7r9Ari8weR8AHOppBN5pyNqGbtcwJFuzknOD1
	 WeYg22WiidGEG+pACf5/gdPNKKhiTtUhgmJQnu2bFdvRV7VFRhs9UjHXK0wu9OGyerbTy
	 hvfv0HtgbK5I+ddszH7y+xiYZIEW3Hb7PZSQzd/LeVhtykt/xmJNdA7fPJIG28Wfr7Hra
	 k+k1xdCHfSR2dYYIRubgN6OcWqLqGZxkjlwBZQO5wUPIFUHl118uZ5Y7i01O7z80mlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ndVpsSqd;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B49E606A32E
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 18:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B49E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ndVpsSqd
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57e47de950fso610009b6e.0
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 10:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841363; x=1797446163; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FEOAvm3SLb9Wc7NTMtxo1troSgxlwcVyAdVt7zRJn5A=;
        b=ndVpsSqdFKjQ6G7Jk21jvIZQ2AsDNlgEi5nwg+EJC1Ayn554qxAeAnyry00nOV/S9t
         inLRC9lyxFGVuI2uVQUqcNln15rp5iCFBe+R/m4qWMtg1nzKyvgI5e/ShdKFmls2b7+f
         AadPpe2k/E86UEu2+HTAvCO8U+PfCORgYD2qtLZVo0ApTajDC4virqpXvB/5ZcSCYWyZ
         bHPYr3+L6ZRy6xCmfumkSQV1PBWyhS/O7ialT/VS/1JXURFl39XF4eKY3FVStPHMAlh7
         fdrleY82jv+J7iVJQ31chNQkeR+mQdu/1UxcVmjThC4vClOOopvCXY7747Bu/oKs4Msw
         snZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841363; x=1797446163;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEOAvm3SLb9Wc7NTMtxo1troSgxlwcVyAdVt7zRJn5A=;
        b=zHuDsC489uvUKOJayfOvLofffeA06kZoNuj9Pn6XbgHP6B3h7tfBN6yNRfi7mSsrJs
         TBQymGedmOw9wgYFVi5atfZ2X6eJg9yDmao5Q42im9v4/CZgD7jVwuiJaNSQ3IdDwk32
         oi3+7YPU+A7OpvWABvdIWuqWXzCbZj2MsbRRRudJz1u3n7E0+3wjFruefvRw0DMJ0O+U
         LyAWoYc+mh1kRSLHryWRCaQYFKHK51f8ilspkYhXu1YfHaceSUKCWu7Exz78q6OKPohs
         QsBea6wiytni+TxmXRmFeIPibmxoaMw6Gfu9rw2TOZ2w0R2w8d/ZcGkwQ76LQUxgRe6D
         SbOw==
X-Forwarded-Encrypted: i=1; AL+hErHFYWUOUWOcnh1kH2viAe7t7zbXnWsamgGCgNNPkcl0cCRGZCYEsK/fUFTZJwUIMAs1Q5GeoPP7mHtfscRwiw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHoyQWKiBYunpJd1N8AsF0Gzg46KK52zCBDVM/53IW+rQDwrOFA
	c29yZK2Ckl65l29YE/iTnNsPOXzwqpLdeagisjUG0lMrGJioYv0/t5CBUCmiDaFIDHiqIk2q3B6
	p/s8nx3I=
X-Gm-Gg: AZFdTZfd8q9VIA+Euc2g25FJPku6Flt9Yt2OnZzyanBYt7bKBCXG5BoAq46ZvIiqjpn
	PEbKizxJRTHi7lO0BNVPd42+78xLvZ0aU1xYUXT/J/G8gwHRLEOCNDte2pfi4OzNv5FV3zBj7o7
	y86R9kdQ0w+bRZdU6WYqDPUDXdEOe1D7qfqE1awdeRIMenvhr6RA/buviEshZgRqomJqOXHrQAJ
	FDB0EhEYHMlyJSZOXZx8ZTY+38gjlBPL1nAvpf3yjtAhUhX8Giu8IPzv4e+SPgCIICfxvbHddoW
	0ntVRXj5C0R8a5StlJB5BW0U/CDBx851Tg8SsGmymhXOGauzIT5y2lyPdDf9URVxXq8Qwp6FhJX
	ydEXirgIewG5NAkgzPbk1Mlkivy+X8sYiT2M/VGYwUm2jhAWpbd+i/faUUGkBMtyRTZBdMHgFgq
	KhUoLgppYYnIvjv6S0PFLiLIS3ZVehvUlzueHBUGHH2sAWrPVkTqhEoA4rF8oV3zEUXiuMKj80a
	0hx+ZE3mD8P5P4cJDYIFu3sJ4VXgxcDiCBAG23sWGpq9fIrRSWQXBopIAkntRV57JRKr6exuZ/n
	Df5JuFazvLvVhBPWwoQNw9JjkyWlCVh0qDFREY0kCNrv0S6vY4oGtgdi90W6YuNmVDMbxa1WKwI
	dQV/ni4h12WY53dYHKhd44HehLt5tEtXjmADLbvZvPba2ctc=
X-Received: by 2002:a05:6808:1507:b0:573:6545:91c4 with SMTP id 5614622812f47-57f93eb06bamr3141616b6e.24.1796841363488;
        Wed, 09 Dec 2026 10:36:03 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.36.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:36:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:53 -0700
Subject: [PATCH v2 5/5] vduse: honor IOCB_NOWAIT when reading requests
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
Message-Id: <20261209-nowait-vhost-v2-5-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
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

