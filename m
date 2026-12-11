Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986499;
	b=4r+poVzu/Dv3nnIoOyaIZp/ed4zP9TAc91VJVC3W/siEYnmhFFNw9y3kb8rCsf5xULWZ
	 ZZVdqPDQ62CkoEDCvayTlv/V1oXKXqBYYl0Uo/Z1QhzCwdx+YovCWbYmg8MLVxZjwqJXv
	 j1QVMva5XUC2cL6raQqp84YXvOHzGarsvWs6IxEu23IxxbYWSU43Eq6Rf25zDyt6OlsUq
	 8XY05THKNd7MuXcdfuirEG5IKwcxBpxv5cJQha4JHagS3oBdO1uC2gCb5VzMCdz2t4LJ6
	 ZbahHeUouLzepE7uton+YgFifEIQFOIheKdSu9wcimdp1kpre6qwJZPrwfbqWLrzXiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986499;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
	b=AFKqGjCnHGKd8uYUa14ZxU1zMyx7OZCqHgErF1MI/enDsNae0VU/ZijCFdAkDSHQR+QG
	 jOd2IO3v6bWCtQJZznYCGD7JDbzlownHqgRY9T7lrek9ahFsk2CeIbi/4NwWa9aggM+ln
	 4W3FoY49uEj/fFDETajGVTbuXDiFZ07zmbJqGacPthioem7TA6pkjBcatXk5vZgMgGG9L
	 3Gz3gdFQTPTNClSMWcVC30WX9Aoc+/uFo/wys8m6BzhaWznZOlJ1H0udf4n3/3mExUmm0
	 yxVjGR5WE7MuarBcCFRjvhR3EE4a0vB3eiuFPC5LED3NDyox+NSbkcu944xcfhaer8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CrakaoA0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A58606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A58606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CrakaoA0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986499;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
	b=CrakaoA0PBpu4wYJ8qjFzEnY3RDkqcE00R6v/pEquZ0xp0SLr2IyRlk6kXXnshY6Up5vCF
	BR69WT83ACOkfHnhxzZo5fa6mSYuQsTaLDZnQbNVzKpwWUlK5d0qGUWBUD+t2goXwlFPAb
	48AdlFM/IXgalD8WJrrMKOM2p5M18Kc=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-483-mjxzBh3HMRKmLXEkiWavUA-1; Fri, 11 Dec 2026 10:54:56 +0000
X-MC-Unique: mjxzBh3HMRKmLXEkiWavUA-1
X-Mimecast-MFC-AGG-ID: mjxzBh3HMRKmLXEkiWavUA_1796986495
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so5014015e9.2
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:54:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986495; x=1797591295;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
        b=sgNEyTgrqtc5+un7gU9xEhHJ289eybesft5ZCD1CMoXe0QXnlLUGm4OxHTRZN7EgzT
         3eiEad3EEDkrr2UgLylYo8rbXPsBw9SGxTiv+a8sbFaDO39tefxudM7C2lFbIFfQFmSe
         8mh2RG+2MieBeh2fPg8eFX2Ow/WC0DCu+Kx7/IsqfoLgxlKLYMBR3aDA+eD0CVQpWtFq
         WKzmQwXYIUlTb8OUYo/vgd8yYXHmKEZzD8+zT4OkYKOP2lVc1jG1R4yVvP7A6k6lcuJx
         Pk1I4l5LThWkvP39Q+GwoyCMRrkVSZkex9Eoj29n0yAtE/l6OTMVhk4JsM+9Fp5/03Ho
         43xg==
X-Forwarded-Encrypted: i=1; AL+hErG3vmv8jy7tRXdSPtBHJdMmHzLGJVrzf5IMFxJI6fTeC5bLyrnTojTqOIKy502hIBRZXPtxNSjK8KAwXY7VLw==@lists.linux.dev
X-Gm-Message-State: APuU4Z//UTtwmkk9p+6971xIVOEDZL5FwBG7SHnxgb3wjEKpHc01MHq/
	vVQNBNkzMXZgAvypub3oVgOCrXrJVMSX74PR5RNKzmhBhifmbcCy14pCr636Gd1gTda+Tdy9nY9
	tscgtbagwyK9PXDECaJFCPd2bXAiQg4YIT06Gh0SL8p4I7lIOrAiWg8mnEMW1gnn43URb
X-Gm-Gg: AZFdTZeUb59bPC6wvMFjXUfc60SggbLcsqgKxrM8lTtUsDrWAOsDiEzNkjveUaTbQUe
	+e7UT+iyAuW8GbD0v+rBNT2h6tpBJWG9xJ7Z2QRtFPXIwznnBkhLF5Ud5+gZKB5uGYjae5Bloh4
	uc04Z6Nl8d9Fqu3GxQnmDAjri5j1jW1dPID8rDsAWc+1dMZ8fM35TLsiJuttbNoNVgyj8A9ckpA
	TUrMJxgpoFgh4HD9tf91DbHNEFob1j6S+c4vSS7rccSkbGYrr8ETci9vGF7yYmlwE/BmYSYAcy3
	FFBZXh2yi90MfKFxs1Dg2LxYpPiUJstlHx/dirgg2uKVybvdrbP5dPZ6T0Q1xpR0vL6+tFG4/Z6
	anDUe5zVrB51XRKl0R4MMuf4FalUXL+A1PfivB4UxHlCyeiqndH1Apw==
X-Received: by 2002:a05:600c:870e:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bc277eef4amr44494975e9.0.1796986495440;
        Fri, 11 Dec 2026 02:54:55 -0800 (PST)
X-Received: by 2002:a05:600c:870e:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bc277eef4amr44494465e9.0.1796986494964;
        Fri, 11 Dec 2026 02:54:54 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm30745595e9.10.2026.12.11.02.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:53 -0800 (PST)
Date: Fri, 11 Dec 2026 11:54:51 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 3/5] vhost-net: honor IOCB_NOWAIT for IOTLB messages
Message-ID: <axvWckSMAeKF4kzO@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: qNtjuxmPcnYf6Tp5AJRIdU2FSPjcV2H3iXRCizUEWJM_1796986495
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 11:35:51AM -0700, Jens Axboe wrote:
>Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
>don't wait for the device and vq locks when writing one. Set
>FMODE_NOWAIT on the device file so io_uring can attempt both inline.
>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/net.c | 6 ++++--
> 1 file changed, 4 insertions(+), 2 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

