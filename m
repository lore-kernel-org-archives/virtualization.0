Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986529;
	b=rFmqstkrFMmf7re+rYPhc7SKLeNWH7dyRe7L+kF2xnNY3hs6QfrWv7ID9MZqD7SzGyDu
	 v68437h+LlilmM2mytFrrsTeHcNT0Uqoa1ASylFGcAlGlaEuPyEUqlzYhW1iKHU3cACsH
	 Trd/Lx/FfvAhD2wgBREdw/7gj3CFU2aHC6k7k6ZSOI5v7Ch0BeQ9HhvEDcaoCiQ2JTrV3
	 6/EltR4GH1BpnrLwuUraEHp64vGrtHjVhiV8AB4Mryhy5t8IMXkNICd7wmm3jXv0RgEl+
	 nI07YxzAll3cw6W5EMprgRGMoOQffIhmru8AyagkO0tB2z7Q9WhQ8Yvaxr81+uGPltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986529;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=b67UDZzYCtsUNjRgpdBM1JjJBkFvvQ5WD1b2yVU0mIk=;
	b=o0Uedj6TzdeeDfFgkaIjtC+pIS4jRPTZ4GgdtESol4dR3Mi1qjKk2G0tVn1uy39AgEMx
	 v5MtyFX2zMZyGnAxmWPTzphy/u+dknYo+a38Q+RBlnD09XfN1z/9fwJttbCEoe+/f9X47
	 e6Brg5lmFHCWWdjHbXqI7I6RbD10wTkpFIKw5vEWGferlw5elGhxqFSZEXBQdUnC4CePb
	 wSTCsfSYN5+591NZUvLafPF7BnG0unOlscxeMxLPSTXK43quB4GvjMEx58JgGAmVx/wUl
	 LGNZhIu9fKELH2OW0y1BFQSy+1tFIVQVPWXt1iVpwMWIyxEICTxBe3IdiZ6mPIetV2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dz44mnKU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335C1606A331
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335C1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dz44mnKU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986529;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b67UDZzYCtsUNjRgpdBM1JjJBkFvvQ5WD1b2yVU0mIk=;
	b=dz44mnKUH5YHzpdnr7umxAAh5f/vTK+PtYKTUktIYzphjts65qlBTHgMT1h8f+YzSMQV1K
	uZz7S3jO/gbGiMDhOYtTGTwUD6lpWdectwDgS62nZS70TaRtCwdezZYTkh+kYJsukaOScN
	wY2MmYGeH2o8T1nUeLR6yyNj1ZUbDwE=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-99--aAG7es3PeqH5pz2b3l21A-1; Fri, 11 Dec 2026 10:55:26 +0000
X-MC-Unique: -aAG7es3PeqH5pz2b3l21A-1
X-Mimecast-MFC-AGG-ID: -aAG7es3PeqH5pz2b3l21A_1796986525
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso4976555e9.3
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:55:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986525; x=1797591325;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b67UDZzYCtsUNjRgpdBM1JjJBkFvvQ5WD1b2yVU0mIk=;
        b=t9DwOFcFPF0rvBFPWVvp7QCCt0K3Je6gUiiTQH3iK6ORt8EoyLetsxNzCnxS/o4o0O
         +oFzvqeut7nB1gMencxfrySUPPM1ZHkbXWMLIRg6kTFsw+YgHf42HOS9kYYyqMKMneKN
         WihdsKa9qPICBlZUu8OX/zcURG9iYkqZ95H8NFdKwDCixgs5pfxKu1ksgKIiggFiKOSt
         O3cGtCgAm+ucumK3A5uOLHiEKoHPz+eX0BwSWHUro2GACPKOF8kvJ8kLU9GF+Yzb3OwT
         oTabtePpTh5KooMUhjE9gCYBdSClR+iyarsQSxVaI12fkClYzls/TD5FNLpWvdAMnslx
         6oAA==
X-Forwarded-Encrypted: i=1; AL+hErFRmJw/ayZQVTCmE5kz7BtyP7p4bX+JQ/xANIfhht7xpY6NDjQUCOyjTz4FXJL/Hok6L8U6E81wtRg/elZf/g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8DgvJJdg7Qf9hJmDqlWjeacItGZRiUHIZxB/t0S8NYZO+0i/YU
	pRNsjv61mzy7qO//Zg80oFaJiBOqNq8cUUdPUCGlOAzGpCuHc/g/2V4216d/MogHt44usxVBvnQ
	hX3EXIAr2IlRE2TxDNTxEfYQWSECw9e25Oo5RvFKbrJTI9XsVc+5LGLZ5CyoRRMWitloT
X-Gm-Gg: AZFdTZeUq12I5zPOnvmSd9ffqzbHULaojdfK0Ljxu0ggnL5AAZrumDqKT3UcP9e/wJ9
	suxjIYeouJvJfBblIy8EgINOKJ0NQOvCaBrTh/SScdOtxTCnu9pwO8J5aG9jnlDybX0BmsSjCTq
	n74vDXH4sqHLYvTg1x3RSOJLJYffiisJKmwpjIlXlPNPd2EP8Z8PTTi/UCfGrwYhuofuDjjmgBq
	NiUCPTmpKIQwg+LVECpjj7AEyCulK6CoibkeKBcCbfzybbk9YRdMq6rUOy65kMcqwP8K03Z7L6S
	KAVDTDyNpMCAXBHJF1uLT0qa9tpo2xYz4pQLFby4ZTuH5Pun1s1uRDYYu8PVdPz8rQAukO82ZrP
	M5Si/N9Wv82KwjU9mn2vQ1bBKAgVMf0uc8vJgl3DABkJZJnoIKZSGtA==
X-Received: by 2002:a05:600c:470a:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bc29f604b1mr28797105e9.11.1796986525459;
        Fri, 11 Dec 2026 02:55:25 -0800 (PST)
X-Received: by 2002:a05:600c:470a:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bc29f604b1mr28796765e9.11.1796986524887;
        Fri, 11 Dec 2026 02:55:24 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm5025641f8f.28.2026.12.11.02.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:55:24 -0800 (PST)
Date: Fri, 11 Dec 2026 11:55:17 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, virtualization@lists.linux.dev
Subject: Re: [PATCH v2 5/5] vduse: honor IOCB_NOWAIT when reading requests
Message-ID: <axvWjR3DLqaDURrA@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-5-4fdb58124b3c@kernel.dk>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209-nowait-vhost-v2-5-4fdb58124b3c@kernel.dk>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: krOInGR8RC77kzzfNcFCNvyiTxJrbKjLcaBRUf3bWkQ_1796986525
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 11:35:53AM -0700, Jens Axboe wrote:
>Treat IOCB_NOWAIT like O_NONBLOCK when waiting for a request, and set
>FMODE_NOWAIT on the device file so io_uring can attempt reads inline.
>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
>Cc: virtualization@lists.linux.dev
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vdpa/vdpa_user/vduse_dev.c | 4 +++-
> 1 file changed, 3 insertions(+), 1 deletion(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
