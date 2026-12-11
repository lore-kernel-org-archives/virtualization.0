Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985925;
	b=aeJoD+7pbSSm2hb0n2I+1Fd3czDCj51kIKKLPZwSm8N+58vI4Malbvh1BXhlxUFpLPmS
	 KyM22jOqnGHjEiFSdKSZOW2Kx2tf0ed2D7y/6lLJWcQPCR3OJfiY2OX4T/X96OW2uJ5BR
	 p6mQcvWUbCiD+BGfOY3lgdUyiHwo2YFoxmbgR6/taXeH1v5hzj8JK4ICWeICUsUAvK/sr
	 jrN5+YjNyXcAE2hGq0rdI1UgabHEWW46nA8jOvYKDMUf3yUxrmEH+sREcm6SVV3U3hn2N
	 2fA5hxkmdAgutzeuV9I/CS52RrUJmcmvTIooZOVuBrksxAvyUs5CPY5Ab9p+Iq51+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985925;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
	b=Uz2/eaNRfZPyn/+b68N14dEl2W9FZS3jZZM3r78aOgzAMmupw+8DOUwng3OX+KzO16Zo
	 jxu66NDV8CwM6J6hp4oTlDD1SwLirvT6FcSLpv4Qe6z/aHegClCSRa/WjANLJ6BrI4yRY
	 Nsv1HgfCsr1FoeVd/4uIhYUc3Y5GwGdcPYhMrQG16rqUcwGj4icM6WoEpai3AfuAM/E9S
	 3CZ/URWcvIFgx/qHyqNl7gzD1iNaNxIk6YXqvMRVVguKNN60Keb0hWr+/+h3CW9FY5ZEK
	 cJ0HSpKHUs/AQ5dcYaWTuwOuq1jpb1iFa4DdpWP9Ka/+/ZyKGPkyqg7nxuxeWF5mNCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Mk/tfu5W";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D63606A329
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D63606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mk/tfu5W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796985925;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
	b=Mk/tfu5WxfkrrMKP744ioCxCiNnFNms/ZDtOwVUWUZysBGAtqo6EIbo4O7XwCWVsYvCXSX
	78fsbV+D+Dmc05dQtuyb1utW3IuPyJVhjUCg8pATatyYpgR/n1+kGEt0JpzpazkPhgYtdn
	qWn/Mnr5wQT6klcRPeRWADG7Y0sVYJY=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-247-yGOJ8wphNc27-u32rt2mfA-1; Fri, 11 Dec 2026 10:45:22 +0000
X-MC-Unique: yGOJ8wphNc27-u32rt2mfA-1
X-Mimecast-MFC-AGG-ID: yGOJ8wphNc27-u32rt2mfA_1796985921
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so537786f8f.3
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:45:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985921; x=1797590721;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
        b=dpZ6J3Fb3sPa7uqsAbcQIbqcAymyMDp7w9O/4tC6BROk/mtqD4XGh+mwyoM564+Eim
         BQFCXOVz6zFUoC5xCRuSWzRrLsjfVOyi16hdWZUCd5iDdhCtBJX1CiCTEfjHVddOSu6c
         a4JT2LwgTY3qUW8MhiHwp/9I5tbzGq2NGZidpUNZlsi72nqUUNjkvhOObqrFV7wkmI9+
         6WtuVrDI+o6USd4qglYZsk0XkuqRBDlf502thBviNw+OMwXDIOKsljveLZtfTQajf9mk
         HFw+vEu5UcSCXDXy92U1bhFg8bNyOtGjLuuHWK0xu736+2QYo61r3ANh09ZA7dslKJ5n
         sDwQ==
X-Forwarded-Encrypted: i=1; AL+hErE0B3xGbY2MGhfFjoLtWx3RyMjbKCSUocGz3FpEbkp0ou+KimOF11DN6K/mAoRaRTlmE8nCSFWxOeLGWFP5Lw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH+edTdabQ25iswZV3IUE5BHIioFWTi2nTaMByfbA4XiFXn3myY
	LSWyYB8EhvrliJ/7LIznT7RzbQRdRl6C0I8f0genlwgFWUCZem+hdoxjIP+gwZ1nI4j96uETRis
	gd+dtXBNTkdX/t4AdkvqDUWnTTmwLgKZ+acDyEf5IugUNzEoU3hEHE2BTapu6SubaHWGU
X-Gm-Gg: AZFdTZeoLUcLauLdA220HeZrawIq1aM8GI/P+98W73oh+2W4nsbx/kP0YiWzwzlCNO2
	qBheLseJl3yKz0ntefNIefXAr9+saprznNMCYi5yfPLgCd0qBs2ytl9SWo5p7hut30UgslbSNIz
	HLz/BV9YGH9ZQZTRV1XerckFZZIySIE8DBgLVdIQhm3tEKHzSPfhUDwM61xsGiRv6OjRx3+HZpn
	vsrtKmAQsVc8RPAbVT57WPBgkQ4ybIamKC4GcyHnzLewE62z69YXd5LbfJ2e/6Gdt30V79099g+
	kK+ga9fYje4waeEXt4Kav96rvNk4T8FBfjQn0tXSNOr3qqIzYKMSmv+MquknUf/Sj5yNryNpEL0
	PfwLsV1uMi27CzIroYjNMJaANVrtxr0y6FG41Nzq8DHh3pvf/U7p5ig==
X-Received: by 2002:a5d:5082:0:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4e33e3b41e4mr2860307f8f.29.1796985921050;
        Fri, 11 Dec 2026 02:45:21 -0800 (PST)
X-Received: by 2002:a5d:5082:0:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4e33e3b41e4mr2860279f8f.29.1796985920610;
        Fri, 11 Dec 2026 02:45:20 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm4550116f8f.57.2026.12.11.02.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:45:20 -0800 (PST)
Date: Fri, 11 Dec 2026 11:45:12 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 1/5] vhost: report the IOTLB file as writable in poll
Message-ID: <axvTxr36JSN6EH_2@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tyI3GYprr8UQpBfSNWN8mNf-QfGUgfgVssAFQyFeuMk_1796985921
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 11:35:49AM -0700, Jens Axboe wrote:
>vhost_chr_poll() only ever reports EPOLLIN, for a pending IOTLB message.
>Writing an IOTLB message doesn't wait for anything, yet poll never says
>the file is writable. A caller that waits for EPOLLOUT before writing
>waits forever.
>
>io_uring is one such caller. The file doesn't have FMODE_NOWAIT set and
>isn't O_NONBLOCK, hence a write is only attempted once poll reports the
>file as writable. That never happens, and the write never completes.
>
>Always report EPOLLOUT, a write can always be done.
>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/vhost.c | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
>index 241a2e2a6e24..9f145a9dc7c4 100644
>--- a/drivers/vhost/vhost.c
>+++ b/drivers/vhost/vhost.c
>@@ -1790,7 +1790,8 @@ EXPORT_SYMBOL(vhost_chr_write_iter);
> __poll_t vhost_chr_poll(struct file *file, struct vhost_dev *dev,
> 			    poll_table *wait)
> {
>-	__poll_t mask = 0;
>+	/* a write never waits for anything, it's always possible */

nit: the write takes dev->mutex and the vq mutexes, so "never waits for
anything" could be confusing. Maybe "a write doesn't depend on any event 
poll could report"?

Anyway, I'm not asking to resend just for this. LGTM:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
