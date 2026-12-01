Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113177;
	b=YzSScMHsjSXxFG0K9qSQ38Z5HnLH6esDH/ky8UqYgUVjp6c4oE6SccCMh5pwcB2YAnMG
	 yBrLKY9yBpqDqZT8Q0zVr9dXYMKFDrip2N3it2jNev19MPddHY7ZA0I8m0DaZl+K16ar6
	 6XRr/Me24oVfnnP/EOgv3kRF3m0n6JS7WD3fbM5reH9R5AIGCWecpXFUFkanJ8v6CW9jb
	 l01LTp2IYiZ+GMsP5cZPxiX49cVLjr7Kv4glrrRBguvNndzhdp1iV370fFskOk8/aJvdg
	 KYN3SRiLbxSOlHL+0pTFqMKnCdHb8tQ2s5h8fYl9CV0YjSTMKSG6CsY7M1XijpdbSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113177;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
	b=JvWMleegcYtP31lu3gnlLqNiJnOltP8P3SmzVZvfrE4G/1dyQZ7YmLyTtIXypJ/5F6jI
	 Jlqm+nOZ2BENvWyt7LEyogO5THE5vCdUTSuE7mG3Tr0qp4H0JwcGaNEXEtwk8tBN49hnV
	 wvZiFApiK/xrxpeV0cnTbRoK3LmrRPh3wMUZ5lt6DEEXUNuGmIDtL78Ubr9K959kMUegu
	 VAE5dkXPqHKNO1TaMq6uXleFrOBM1dCTpxbif/mq+ABfGGsF5BO304J5rmubglCXprtFE
	 r25u3FRZh6w29PHyR94lL8Q1HZWe1Ci5yIFBPdZLUxcMW/H0j/4qwmZipehPgFTGY2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="RpVagOv/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75AF606A33D
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 08:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75AF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RpVagOv/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796113175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
	b=RpVagOv/Kkx/K94yY2tTUS0IKx7vndOlzYtZBLmeQsmDb59gcvoM9yZe3OVM4+GXICz+m9
	UaBKvR4vBiSDz/aewGSeOMOy5Ma1DwvUaRMnU87wotN/bwMLYvK27qpZSMjNK5NLqUjiXr
	O0pPouA5cOLTHuhOBKknt4fjkFO3JJg=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-588-9ndYpum_NbWvGBVZyST_Ww-1; Tue, 1 Dec 2026 08:19:34 +0000
X-MC-Unique: 9ndYpum_NbWvGBVZyST_Ww-1
X-Mimecast-MFC-AGG-ID: 9ndYpum_NbWvGBVZyST_Ww_1796113173
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a68703d177so5492877f8f.2
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 00:19:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113172; x=1796717972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
        b=DEU6mooYCwVgmNbQOcE5b9aM9+kMH41BnD2cI9v7tQjIn3nec9uFnSNTW4ND0nKjea
         7DEAxQp++XtkdYDig5oIJNpnM2MNupZZ77FpDA0sguxJ59KYEgKdsvz7m3i9K2Ldd/7v
         BA8K0uNIyW/zthtN0ZWWXWjKk9/fRsjLPmcxdMKxoeDT6dVLpEw0GvFAzx7JY0fT7voi
         kfKfshVuazBKFdzK5QVPyswYqB0yQtcNvYSRPmvfBeEoMjd9b+wWMC+ux7PdCXHLoyxZ
         d9BTVZ4PntmSQSh7mf2d/k0t/pDT+hr2cUrNVhho982BbcGiddZW21ZYQ3eNrRTwj8F+
         kvzg==
X-Forwarded-Encrypted: i=1; AL+hErFBVeZefOJUnuBXcqBNTyGVl2fJnzllXm62QLTEdeT6EOKmnnJazQ6CcR/SfUfPYQTdie7bX3nM46Mwx2aUvw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+5MqSeQeP0abGtZiXDyzJ5rchT6KcuaHee5srrolh6f5JO+3zU
	SjORKl027+aUGkbTd1WJA63M/PV/tlkbNqcWDXXxP5Ff9pZUu/xSWH4ON2cD98ohjsgNQrPKED9
	0BgBDztzFdX/feEFFXOfocf8WiOT85Y9DRVqrCWq1MaGxSLkm/kO6nGrzwB9cmTA8UO1Y
X-Gm-Gg: AZFdTZf8F3+GtKPSMPOpC47Ge+SaHx+tGOXSV8ks9laDrjWJKL1aVT1rC9516kwG9sW
	WHjcQRxtQR4dlQqD++kcIoIchH+gd0mRaJtRlCUGCPQIxOj4LhPnEwaBDXrEp3iHtALEqd9bAF/
	Co7mrdcONlBDgEgEFB8mCFbHouP2qx6DQPL8CSuaDbah+R0idFLj+QgudWtT9ciOqUrEybBYlAP
	UiJmcV6ZZABB5VqEKqRhRc3loucWBfGBKFAHNaNOS47qnMl15Cn1/hgLkgtC3mDNF4OFneOs4Gf
	hWJZ666Fz/pbun07gfnknmXPKM38rJnjUZx2ouI+lkWhvG61QCTXvDDdLCNcrtRae14t7SFy37e
	Jaxa4QWEPhcJtxYmLlYfS/mQ0/0HYsiIl8C3zMKg64uKIsscbDi1XcTkiMpMuGWvU7ohDn63LSY
	dI2EXl/THRVmhnPA==
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr755878925e9.13.1796113172510;
        Tue, 01 Dec 2026 00:19:32 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr755878465e9.13.1796113172029;
        Tue, 01 Dec 2026 00:19:32 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1822827495e9.4.2026.12.01.00.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:19:31 -0800 (PST)
Date: Tue, 1 Dec 2026 09:19:25 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <aw6C274rBngi0Xy_@sgarzare-redhat>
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
X-Mimecast-MFC-PROC-ID: DeRYPzTP7EMnwVAscj3Yk-aeJBaNYtDCbQpDWCY3cxw_1796113173
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.

Yeah. I'm happy I convinced you, I'm sure we'll do great :-)

Thanks!

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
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
> 
