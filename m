Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706044;
	b=jW0OW6WdyrLGTC/NP2PzzNyJuffIqVX0oDBHpQB9F59GuK+zZisc8pbKrq9dVXCtoKb3
	 /6yqI2HsdBBUd7jbm9WL6rn5e0989CXAmcxz4kjv+CGM/flZhSGvWAA/yDjg1WW0JwHOh
	 GJsyPS/fLH6dwHgWd4bCGJLyLaFBug+9ZZTok6O4/4t/QS9biqCw4wVNtI8XLSNyM3fqH
	 pNxowc19HbsPNfx6vfqI8zDMXo92/RTQSmIw3xO1+E37mdhdBANgGAW+CKeV0wN0cz7q3
	 zMFrGXAF/Q/USeUBDPC+pfhbF1SBZcz/aE05bZF0OiM4BD8KyVaG9jn1W0gowIm2oEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706044;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
	b=2JjAYLTYMkPp3FaED1BAjj7uJNaT6CatYLMPYXIUHK22+yELKacQDMNHZFGnlD+8jwZp
	 AwQXijwcER1evhuzjYWJxvwCJOliSgRsK+JIyUflMU/ZyfpL6pR0lzGXAahyDtLa6Kx7R
	 /jM5vvjSWVFyrmjPXspkFDLITWB6uBdFc0ZFu4P39+N/M9kd3BorvQ9VzUdDpfjtkSHRW
	 Wf4ecbUlY2ZOkT4ue7yBWatsoPLeAt0xQM53jcxcPmFyJWkrVCC4E+BxiKsxq6CcTXG2J
	 ca4DSeo6EhHCRUkscdG/dYQcpi9kvOSy8gX4AIUVu9zwmtgvg4YODlYFmWl6q0v3PEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Vj3qwM/q";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAD4606A684
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 08:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAD4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vj3qwM/q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798706043;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
	b=Vj3qwM/qwkrRqri3fYlkEmBkWvK6MZJoN+v843QNPYl2W1gsP3/vL8Msvjsph19C1gBN6E
	8fXKI8XafwwCfiaoTdcv0RgHRi/ISlQBGTtAK/1raNRF9tbhwnoB+GTOH4N3KbKFQRpEJ2
	cEdYFAlei8L5dQ/9anOIiEy/MYwCIwI=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-8-m53uTOakMiqGCF7_ENLBUA-1; Thu, 31 Dec 2026 08:34:01 +0000
X-MC-Unique: m53uTOakMiqGCF7_ENLBUA-1
X-Mimecast-MFC-AGG-ID: m53uTOakMiqGCF7_ENLBUA_1798706039
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so103451575e9.3
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 00:34:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706039; x=1799310839;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
        b=Id/UB/Aqb/7aLYldaU6MbYQuccqDNM63h5WCSevyQbmEptTsLeY4t4rlp3BQGEzJRI
         +a0mOXaaneAK+5NeGd2IhShkY+1oDUqjJLhdUz3sb9zJulFdlXrSIv7OyyqHuj1LjiE3
         HvmyxTvGl1a0FWwbczrT7eUpaUxW+wifCh2h1oIjZUdo9be2urPSxqIKPE5kvI/LGfBb
         QYxyFgtF7h25C11pYzT7FmdqjiQCvysg8iQvT+IOnSlofC1TqiVHJ/yW62dtlWTaGtgC
         cebs/NszmVPMq3gjKdQcnarsW3vXv/q3PkiBFg86tQFGhzfFBqis3CPSdDGVCOZNXeqm
         VoYQ==
X-Forwarded-Encrypted: i=1; AL+hErHmR6F4F5JGZTso0bCr5YgoVJSsd8cmAu+b/U+6LUPRRv5hABvlkJYfVxymg4Z+FMncFetcM3cPrOfkAP+Ing==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7AvN1AYP7vIyxO9h1S7+v/71ul9/V/Xktr2yiIiVveROuDvrX
	MNjNImg5jq7MkGJKxBqhBYjwpm03Tfj3V84hg3CgZk1AW4Y2ZVcPflKJR6vCBrM8WFIB5CZkDkm
	YDZpHjtSYCd/7+V4Pt7MTMpR0ldZj5aDwpPs7C4tCqK5H3E2sJZAphhLu0b5tHMv3vHcU
X-Gm-Gg: AZFdTZcFCSctIjlNMxhet5m4Kv6NIdI4A26rc1I68gpmpYQLzAuU4gBp7GykaTExVDs
	/GqeWg4smns6dGzTtsAdQoUZo53fg7UXaYtmYBpX8ut1ac+DJSAgBjwBfKVw/FyRObJeM6mnP2/
	6JyMd5MXzsxw/Jk58absRtoD5wf7BFxDJc754Av2PzDFVnRIA4bfvWKkjijatVSq9owrg6IEUQS
	daLTpaIesAQ211hEj42h5RmX3P+Uq3rC3gDvPHRSj1ywowEp9BIEcXWnwAmXdTga2MgoL8TKJsx
	oFcvw+u1YA1qlftUnLXovU4bSNy/uCWjYeAw1abJhu5mwEl/BIf7pAgfGJ4dbUtjSkmBcGB/lW1
	0pltrdH//Per2K6NroLUuWFNHdpc43LxJIMDYlk8rMFK+dJnflZSA
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr445060575e9.28.1798706039327;
        Thu, 31 Dec 2026 00:33:59 -0800 (PST)
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr445060155e9.28.1798706038776;
        Thu, 31 Dec 2026 00:33:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm922088845e9.5.2026.12.31.00.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:33:58 -0800 (PST)
Date: Thu, 31 Dec 2026 03:33:55 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingshu Liu <17868388227@163.com>
Cc: jasowangio@gmail.com, eperezma@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	byu@xidian.edu.cn, Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: Re: [PATCH net] virtio-net: require CTRL_VQ for DEVICE_STATS and
 CTRL_GUEST_OFFLOADS
Message-ID: <20261231030828-mutt-send-email-mst@kernel.org>
References: <20261228065653.506891-1-17868388227@163.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261228065653.506891-1-17868388227@163.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Wd2djCTceraqeRtIRKHuqQOKHpZIkGTm6dha7Fz5JsA_1798706039
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 02:56:53PM +0800, Mingshu Liu wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_validate_features() requires VIRTIO_NET_F_CTRL_VQ when a
> feature that uses the control virtqueue is offered. The check does
> not include VIRTIO_NET_F_DEVICE_STATS or
> VIRTIO_NET_F_CTRL_GUEST_OFFLOADS.
> 
> Both features send control virtqueue commands. Without CTRL_VQ,
> those commands hit BUG_ON(!VIRTIO_NET_F_CTRL_VQ).
> 
> Reject devices that offer either feature without CTRL_VQ.
> 
> The issue was found while testing virtio-net feature combinations.

This device is out of spec anyway...

If you are bothering with this, maybe, instead of failing probe, let us
begin to disable the features to downgrade gracefully?  You can still
print the error.


> Fixes: 3f93522ffab2 ("virtio-net: switch off offloads on demand if possible on XDP set")
> Fixes: 941168f8b40e ("virtio_net: support device stats")
> Cc: stable@vger.kernel.org
> Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
> Cc: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> ---
>  drivers/net/virtio_net.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6739,7 +6739,11 @@ static bool virtnet_validate_features(struct virtio_device *vdev)
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_HASH_REPORT,
>  			     "VIRTIO_NET_F_CTRL_VQ") ||
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_NOTF_COAL,
>  			     "VIRTIO_NET_F_CTRL_VQ") ||
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_VQ_NOTF_COAL,
> -			     "VIRTIO_NET_F_CTRL_VQ"))) {
> +			     "VIRTIO_NET_F_CTRL_VQ") ||
> +	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_DEVICE_STATS,
> +			     "VIRTIO_NET_F_CTRL_VQ") ||
> +	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS,
> +			     "VIRTIO_NET_F_CTRL_VQ"))) {
>  		return false;
>  	}
>  
> -- 
> 2.34.1
