Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986486;
	b=0oakqO53Y30UaOsvv9iAPjhDe2mALhI8eS7ZnaJmJjjCcsk8t/z/4sDGXhqhclbadYIp
	 LRmOVyMWI+jFalS0Qpyq/PtJc7pRui434gjGIFLR4ka81i+cR5XcXkSgKNv7+SOadOOas
	 SThPz0K/uGYcluAEaq5Rv7ELoWGSag2OZSWnbIOMEgncGbNC9eHY3OnhRd0W+4sACSGNl
	 l4X+TRCj05a8HlgAFEn1I+HEwQbxmwwVK5jag0OE70+XD0XtpjhR1GNaPRIapOkwSTlba
	 1U86UdtAXRyVmQOlxgNxGnx2Rk7VVt5Mse8CeNwyT0hTlDmXLAr850F8leWd75ekaxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986486;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
	b=LvW7bn1b9Cm6wfqNl5iZWouaNB9QtN7hIX3zh6AiHNmbyN4e+1FDcUCf2c4+5aGSKkv0
	 ISenHYPl5MsmxT7ECVpIO3g8jl4XYBBUyLUPMJ1fWhWcKK9FPu/RfCLvE2MdF91z8n6/H
	 BH7poHjlp8zIoCcBotz/jcWS3BdxvoNK04tplCvzM+M+X2ce8JzFJjHiLFa5dNgNC1Qjy
	 BHCNnpb/9nOpQP6emJX4btVDw0AKJXVI6PKolNIVeLI2RV/mBa4QXLt7PnFIaqXnAcBnp
	 YM5+Vi9LBBSbD1xuYFf+pr1A00zsaVibTLIZC1ysqwW+ZC9kNEX3fvsTO6jSiwlzbag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I7wfPu78;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E15606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E15606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I7wfPu78
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986485;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
	b=I7wfPu78SWigQq85hMpwgE+CssQCbx11HUWSa/sdxpHu3mFwoonmOqyUV2gdTXjTBfJRlx
	feqdLGJ3ZPkKIwd8YdnCwDa0BF4TIAaDyeFcxADLmbAfZfEKOcjZWciGX0JnZ1Ha98VcCs
	AXnyELadvgIMvr1q3uA5PnEf9eX30A4=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-450-aUgVs3Q0ME2ZPCg512_Gaw-1; Fri, 11 Dec 2026 10:54:42 +0000
X-MC-Unique: aUgVs3Q0ME2ZPCg512_Gaw-1
X-Mimecast-MFC-AGG-ID: aUgVs3Q0ME2ZPCg512_Gaw_1796986481
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso394532f8f.2
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:54:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986481; x=1797591281;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
        b=sCrBcLradsze2PoJZa67f/emAAkgIywR9xxEzVoNnSUtT8xCQr+OFpuEODWjVOqn7J
         c6CexRH2dWvIXB0zx3PH6HvV3f0VBFgVvVYFNhIvK4T9IKlBA/mUZKh6Eo6vyb91dGks
         0fGdgWX7pd/P5QJC9M+TyRRQwmG5RH02y9RkONd2BBOW70H+vvVNu0FODxlag1sNjfsO
         C1eNgKo6SmHFTMvzrUgF9gZ/GzhW5I+fdW24wOyyU3GspvHt5SWNm3c3XB+kG4WQyK0x
         fjVIijTL9zIBOgSkpP4h66pCR2zWOcwsnFJ5foj0/dlkLxiLnesrg4fgiqO1RoJkCv8P
         6AbQ==
X-Forwarded-Encrypted: i=1; AL+hErF9DUra/2+G9+UNerdZk9QDBoU62kRRZHvjs98AapcWhSpHT+/4iBZ8zYhfAbBQGJRdfHpNxLTCFM6w4kEbKw==@lists.linux.dev
X-Gm-Message-State: APuU4Z97Qnj77NKaycfdObjOijekOfPk63ne6Pi9z6bb/RXJfPmZaKpk
	T/OWczntCmnJosK5N40Zm9X0vS3QHHY7bUE0+hCXWCgA4oBX7rtVV29KS88SdWI7rXjNkpMrmUp
	SPAR/wV6jyhPOYs9Fi7WHpXEppQMJXXF6oHLsPMCGzHVm7U983kAd1vO9H4gJFiC8l9TR
X-Gm-Gg: AZFdTZclbrgbvGT7lGVNOQeApq3+bwHcfBGguMic2QFqPNIa6OmI6mWK1DnFGwOKKWO
	uX4xI4zU9++ed/A/+0HE/gn6afM6rFeX3+dzReyjQL375V6LAV3f4cEI5CJ6Dq2q/r3JDrIAr/q
	J2GGyn5Ha+zq5qgATspvZY+9FcvRTvz9DK8jpRmCXYK2HHTs2gChS4XEE5iopsLtIyjI3TLAyC/
	3XptLg5XWYscH/A9V50z0uwNE1XOHDc0pymOuBFZkc9xaadV+PrK6Tbd0fuyOUKfxgGhniVesLc
	KlXtKqRT0tZ45xani7+OOPzEv5z1EoE1e1+l7f7qkcyhf533pxrSCkgbuces/a9UtYTCj//pkdk
	WowLnbPcAlnRP+U11izZluT6lYPydYO0CJyKffNNV5+bWpHra4j/MOA==
X-Received: by 2002:a05:600c:3b12:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc29f6044dmr29520645e9.15.1796986481427;
        Fri, 11 Dec 2026 02:54:41 -0800 (PST)
X-Received: by 2002:a05:600c:3b12:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc29f6044dmr29520295e9.15.1796986480967;
        Fri, 11 Dec 2026 02:54:40 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70df31sm57634515e9.2.2026.12.11.02.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:39 -0800 (PST)
Date: Fri, 11 Dec 2026 11:54:37 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 4/5] vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
Message-ID: <axvWZFlDD4k8dS63@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mQfSuLkEHJLXPMwqRUd7OmYqSRFZhM6w-HD1BNxnToQ_1796986481
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 11:35:52AM -0700, Jens Axboe wrote:
>Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
>don't wait for the device and vq locks when writing one. Set
>FMODE_NOWAIT on the device file so io_uring can attempt both inline.
>
>Cc: Stefan Hajnoczi <stefanha@redhat.com>
>Cc: Stefano Garzarella <sgarzare@redhat.com>
>Cc: Bobby Eshleman <bobbyeshleman@meta.com>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/vsock.c | 6 ++++--
> 1 file changed, 4 insertions(+), 2 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

