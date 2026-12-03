Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297828;
	b=ZWBj+49kkRPu3Ay4JiiEHopDShDiKjlGpyHgQ6PZ9JNxlP0g40OaAvu648ArJy0bf8dU
	 IOV+495/rM5H/4bFDpKBvnUyHrW+k2iWBQUuj2/uT8/4Pxmr8cBmNPanAuLP5rr8RflZ8
	 HWPEVq1Re24LUdAoAZAFE5mUxd6oZrMMBDh6d5pVtPY62PuPWaIrsZjhafeEa+lMIMsQF
	 jI5JDNFsxcrU4CjRdFXdevATIuhaODXH9BhyoaL5SnL4bNLU/7EPJQaIuCS4QkScqtBgy
	 NFgZHLBMzv31YQMbwPxlGeW7srYWRLl3bveoCrkDjk6bTCoijGnuCo9zr19cJbkozrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297828;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=2857yGa4VWjijV47lll5X+0Nh+xJAT3nsROQ2Hue3fK9G3Yl2/y1dUrI8U8inAUAy5iw
	 bOO/KxKQysb+5DidC+H+8zYTgMFrWBJvjd2eS5JPa2nQoMbLQHc5LadY6g1a3gfsw+0vP
	 y83juG89EokUZNVEFPJN2z90nHMmCXb6xj0U9HRMMVVIYz8LTHYzinH5/Es6FueyafP5n
	 TOyiJgo7Vs1pm/LYbPjWX98M7GMxgJRrVWmpr5w5Itz6dSMCskn/lKtCQRlvC+BamgI35
	 VXAHFbvhhYeVR5AwQ1KqwqeZC8jyy3wRRGVpJ14U6QLmGKwt2IjcMaps4hE27pTm4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTh08kdd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A21606A32D
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 11:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTh08kdd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796297827;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=RTh08kddMvRlvhX31hsUvy4WlwNxGzwZR8s6u71+KDJU2uY0dk8ONdVXoFIJEj5U9oOwnM
	7ScP9T/Q2Yr6RfrfCBOvebFcZ4QMafZz2lYvFEuIvOFVd/hJJuD9eBXQKhOD7mLKuGxVeJ
	COQgVj1yNGO2wOiHksiflmBjdEnvfFA=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-4QFnznLGOg-GFjYXfaE4Rw-1; Thu, 3 Dec 2026 11:37:05 +0000
X-MC-Unique: 4QFnznLGOg-GFjYXfaE4Rw-1
X-Mimecast-MFC-AGG-ID: 4QFnznLGOg-GFjYXfaE4Rw_1796297824
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so9190911f8f.3
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 03:37:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297824; x=1796902624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
        b=OyP0QoMhOCKMQRWCBRBKD/N6pQPLnLI/UZY5r5yjJ5xOweyKfBzibsRDAoCFqgg55S
         2X9ZTqIW9LBouRLlFiOKT7VgItRlrf3aNkmTSSVFU2TX5ONwsl6amRj/zEj55KOK2AyS
         WdIVVqYyFmBUjYo9DX65tWEwsiXM5BFMcfHoDvaPebLiSWPqi09Aiz6i3YmiPZrdfwio
         YsJGF/LkU1t6bVVZIiWjMhvmy8avWT9/I6R+f76qBmkS6z9ajdnYl2Pk2OB4TyHgfKuX
         6LQ4+JkrpJQVvMkH+lR1bE1DWPhfLsCC1P+KtNvay0iQ9QKhY1ZH3difXz6EfE/utRPV
         jCDg==
X-Forwarded-Encrypted: i=1; AL+hErF/keFIY9EEd5AeDOD0CsA7+ppN63nmezFOfRLzzxYQJxL4YyMAlwLfbv9svZCjxEziec6kHMdf++tForMenQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/H4pCTYZcj0X4YOPAmaULrFgTi0Uue4gZ11eGImPM9+1a81LL4
	Dvf04w72pdTWAuaggNzWNZRNhruPAqsz4A0l6VQ9QSAzdR7WSQ58eSxqpSbKg06Kq2I7j/AB/qK
	GA42f236m9+IHYYvLFxtx+Nv5rqwBEBGuYQqgrQlzC5BC8ejVvMyKR16w4rYlmx6XNfmF
X-Gm-Gg: AZFdTZcDPvkwr4DgHK6WM70bb+uWchoazzJcF1c/PObkIShoXf3CNFqlWQ2BW/9vzUp
	JgYverHzVINVEDWyB1lmjOwZkXAKZhQ88gWyofKhkRivVk5z4O4IBnOQehP+bmv0X0cJFx7An/6
	MwGsoqRrMYxxGARK6w3SioALHjtPTUqRlNInLYrQKxAWiHcGa+CRcvtT0L5p4UMw7ZdfjPscygp
	qufbYvvUJCDkFKbBe3N2wZNcrnx99VpDpRjNm2TodpTy9i0vAiTIy++IclrHKx8vDOyGjv0juq5
	FYgGIAFbLTg2smSRWmML+4VlzrC8ieAGsPXXPCLW4QrhnQnMRqYULnnJK9fcpzPjGK/mHbXzTlw
	x29VLKdT5tzP8Do+/SfqLTNU6haVjCt4X82qABlR4sw==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859516f8f.23.1796297824059;
        Thu, 03 Dec 2026 03:37:04 -0800 (PST)
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859464f8f.23.1796297823555;
        Thu, 03 Dec 2026 03:37:03 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm49534321f8f.12.2026.12.03.03.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:37:02 -0800 (PST)
Date: Thu, 3 Dec 2026 06:37:00 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: fadouse@pm.me, Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	Fang Xieyan <fangxy@xiaopeng.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost: mask the in-order used-ring log cursor
Message-ID: <20261203063642-mutt-send-email-mst@kernel.org>
References: <20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-v1-1-fc1253d60351@pm.me>
 <20261203035348-mutt-send-email-mst@kernel.org>
 <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7_Hgp4MdUv89EdsYv7gf0xItXMoPqTh2V0wDPg-Sc5w_1796297824
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 12:59:58AM -0800, Dongli Zhang wrote:
> > vhost: reject used ring batches larger than the ring
> > 
> > 
> > is in stable now, and seems to be the most comprehensive way to address
> > this class of issues.
> > 
> You meant mainline tree instead of stable?
> 
> Thank you very much!
> 
> Dongli Zhang

No, I mean stable.

-- 
MST
