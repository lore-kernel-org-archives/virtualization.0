Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128732;
	b=vWpUf6NIIqICBjTLgRjM8dNPxwHd8qpL5lFkJdLmldN88t0e7xdYtrIl1Cj6HW4vufip
	 07NW58jETRKu9QrUjAiwEVehBKpbDPditFpqHHDS0ikIIzOi9/1Hb8F4sy731QVVoZNgg
	 xRGwjXTnvYykFCnD6pH8qlxop3eRCpB2rKK0cwsZd24YIeZaaVdVgsDqdPgVQ+p4OMcC5
	 L3LnMerA23Xm0jLe3CUhrlNqZFoGcCWCfnsQwCRS3LPXPFEnES0U2iIBraWjES1WKz4PY
	 jH/AN/MGMvihiE6EKdozhnIojIJcuEVmUj6JkG5ym7B69QaSMQIXT6nwepR6j+WkvCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128732;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
	b=G5FI+382ZcmETgnCHjM0p3qX6lfqmIYOa2v5U6ni6EY2YdZdZsRlJyLFrF/ZhlDAYhNw
	 7owDdCBOX6wRx0BTY3GsaIt91bTeBOfL0MDwkofPKDdKZXMoMyQXgd0DyBbOnSkbNHtzb
	 VkvSHmTH2wXJAPDwJvuut/G97mLTZ6zwJjDK864VoEBPKxSSTlQKf9ROcC8GAJybtNcPe
	 ZzBl8YSQWaScQPj0eYUktljd1905/eNTmb22nbtkoSoSm97+vmAB1J1eUpDBZ9tUu1DDE
	 XIuMJaNU/x3PWH1OP9q5ufXJajKZyQdR5DwVLYrQOBHGDy3Hae+o7TCS32aHP8dgk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iWqfErVG;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E6F606A69E
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 12:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E6F606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iWqfErVG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796128730;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
	b=iWqfErVG06JL8TfTDYr766quPOtJJHPAefySB5UCPXnlhFOt9j3L6Jv2s09h4Wb2j/isdX
	/8Em9F5ObAboL0vbehyxI+Yp+K6+3WbWrQx0Ovup4oU2/CovjFA7arK4kJpT1O9dCyQnNT
	onWx5LzE2I6mHI95+MVigvAEd0rZBEY=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-677-sJWy9PqHMxqyYi9p4UqVgg-1; Tue, 1 Dec 2026 12:38:47 +0000
X-MC-Unique: sJWy9PqHMxqyYi9p4UqVgg-1
X-Mimecast-MFC-AGG-ID: sJWy9PqHMxqyYi9p4UqVgg_1796128726
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so102437345e9.1
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 04:38:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128726; x=1796733526;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
        b=MBSc5tmmSNX1oMlcG4w7R4D/vERiN1TRN2aSaV7XICcMc5HvwjB0XlSw1vkSIm94T7
         abxvr4iY5PmzzQHXDmLAftvx9RQ+me25d1XMhVKk7n7KYtQnbxFBc28JuezquN5OY9eu
         +EHuIA+VRZpfMl8Iqs45HE7pc2qIaHtLGGbU9a1ZIzjn6l+CieCu+Xxvh8sfFTWkw4Dp
         CBVXzovhnrBtgvXyPB6s0jIL3RuCdLBzumf6LSI/iVyw7cr8dMnR4PSpbohruYJIqkgF
         BGSt5nAnJl4eR+0tD811FpLCBKmmzPUWyoxiwZXvlrpZkO3mb0Aafl16JbgVs6/GjKEQ
         Q5yA==
X-Forwarded-Encrypted: i=1; AL+hErHr/BES6484QDTutzvZUKfvZyMxOcpzMm9+QdQvZaPa6J0XEy0y84AvzoNk9PJqijTpZUJIMbjSDZOFJd53Gg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/6c/85dKkwiqMeJ9+yCiyRqsaSd5ms4Z3Arp0T8MWVxh/MBhs+
	IzYdOXB67YTOFSTuvNPgKnRUSLbc/DJcchKNvanHxBh8xuoK8xs52DgG6BzNEv5BmhY9BvPM+qj
	aCiCfynqNCipg6byslRVLNVj4Dm4wOG10Y2LgJGjOpkWLGfQ8r6CrQbeJYWEf0oNUUYnU
X-Gm-Gg: AZFdTZd4nipal+XiuTryXa1POjqPABaz85Q2FboZr+QVyAHkU/NXTXbcQmIb0IXZi7y
	bKhyUuKmSTAtbZh629st/frhPCSm4sfLCL+LAe6QVvvOPgqPf2coBMPzQv/cLr01YQRsMHzBjuK
	UYXvVQjO48KVGvkl/GP2HGSCeRa+hhPIEarjrf410q1837qR0gdrJ+/d/wQZViblA2AYc+p12Et
	vQcdHwhpsnE5zITydStFZl8E7KaLORKd7GAPub96B2nXg83qcffQ7g7yAY/cvT1T1MexUpbClLZ
	nsQXb8f88YGioVwUJYRKBJFDJbTeRUT7gamquLlm/pogJcRDWtk2IwgwUeqjkDGXf4DdNK/2aiK
	DzOKmvKq0unVPi75kHsm2KeJkvAWZoyIlyLelKPqgkg==
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id 5b1f17b1804b1-4bb887fe8f1mr712682655e9.10.1796128725701;
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id 5b1f17b1804b1-4bb887fe8f1mr712681795e9.10.1796128725098;
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1245966345e9.6.2026.12.01.04.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:44 -0800 (PST)
Date: Tue, 1 Dec 2026 07:38:41 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <20261201073815-mutt-send-email-mst@kernel.org>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vIOEGAl5sON8IAqBY_k22a7RCbiJdcNQdVTx2WNtq-s_1796128726
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.
> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>


Acked-by: Michael S. Tsirkin <mst@redhat.com>

Thanks Bobby for volunteering to help with this effort!

> ---
>  MAINTAINERS | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9336fa93ce38..5d7e26b383e2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -29628,7 +29628,7 @@ F:	virt/lib/
>  VIRTIO AND VHOST VSOCK DRIVER
>  M:	Stefan Hajnoczi <stefanha@redhat.com>
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	kvm@vger.kernel.org
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
> @@ -29945,7 +29945,7 @@ F:	drivers/media/test-drivers/vivid/*
>  
>  VM SOCKETS (AF_VSOCK)
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
>  S:	Maintained
> 
> ---
> base-commit: ac4607255f45f64654ba7dbacc26ffcdef21576f
> change-id: 20261130-maintainers-9e211de44e69
> 
> Best regards,
> -- 
> Bobby Eshleman <bobbyeshleman@meta.com>
