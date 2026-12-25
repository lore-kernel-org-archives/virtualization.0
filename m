Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193377;
	b=A0jeXb0FctWVCKYOfZSYlTC5LIcj4CZeq7YNcU3lWp6rPOLnUvPPBM9Dgjlxzt2geElD
	 asT4UZv/0Y/zMNzJFIMCcMY6pMTQGqIQrBVT2gK9v/sSOD9gUquaHJZuLuQ3RazhrHsuO
	 W0dFt3sYsqzEuV5sapeaJBrHcFLodHGur3683AiWEUJHO6hhg9PW08ANm1HMywwctwbAz
	 QXeT5zEQqvoIe4MMNFWO9dMATx9g5WxYog8tJWwmArp7mbs8LlTMut/z7ezqGTUv0J85H
	 TlfpCeMTCS9N7pEpTIrAQyFxzvql2GjBtOqqze9BuudXneQysAxwfrZYdzeJDw9F9SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193377;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
	b=Yi9Wru7VMi1KCyOurWKF2P6z4BfSghV5/kv0YFjAL5WekkrMDj4HNyf3EsPi4lcRl3wd
	 Pvi+RAdEZ9R3fYUjdzZ/iFiwhrlIz6I4hOtWmaKidn6XDDb+iDoIc434lU5v4tV0MaUgn
	 siioJdtGvl9D1Hvud1kbQ21B6z+ogTkpGH9l5iw/5cA7DZNUTs+RA1qM3LL1pp6ufM/NZ
	 StNvH4OIq3GQNUqLzkmCgUisuP8qWmQ6gcjjaHObaC6SCKR3g/f+SnaE5myi3iLByJJg5
	 B+LtbaVKZ/VjqMba+KGH8ldze1WrvrzXJWXiqcOphL+NyZ+YKLrhKuWz+MFxouf4jeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iukAm+G4;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71A9606A321
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 10:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71A9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iukAm+G4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798193376;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
	b=iukAm+G43nPZnzvodsNPIB41SVkAGQmm0nSHB3M5qiDiwVTDBhuaQNHQ76UOUimO7l479i
	vCJ3A73AlTvSCHfj9so8iLFSkiCGMCZEG4iKsAAK9F26frtupiZmOBtxZiax7yTxcMexZa
	dI+E9H+/LBLTN1QY5RUrNCjJpnlmqXM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-i8z-nl_QNTy4ByV7Hxc8SQ-1; Fri, 25 Dec 2026 10:09:34 +0000
X-MC-Unique: i8z-nl_QNTy4ByV7Hxc8SQ-1
X-Mimecast-MFC-AGG-ID: i8z-nl_QNTy4ByV7Hxc8SQ_1798193373
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so46996185e9.3
        for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 02:09:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798193373; x=1798798173;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
        b=PJIqFye0Z1+wk4JvQM5pMhq8JBxJq1zxzMq5mIKbEBvkew42mWHqfv/KjKdK+C+XA0
         VlGmIvtqcTaHNdGX49izZ7CqeuT1GTq26SLwPbuAzxnJtald6TjBRVdMKprEgyFEzPQy
         giVf+NaYhItZp+mOvupZ9iBBrvHxVwnLcIDSCHnb8DAKG1b8kgdcrn0MplzoxmmwJ5J+
         TKhHtGiUD+JEbrTk+eAlutZIPu/5cmPFLyvebDPwanMO6jiIlOL3mBuv3gH50M/aV+iC
         3qKFqTuhDfPXdMIXJdEoP+xyv19+JXe4RdRsbTAsWcCHc9krlRCIASexZMyQDpHlQBcw
         13Hw==
X-Forwarded-Encrypted: i=1; AL+hErF5w0rgmBufxlaz626WPNemKN+gygQPT/vRkBAkvEKeR8eYCvMEXBM6bOBZ3CtEknwLKY9oqlA8R1vryZGTDw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFSqIXmgLJsw0Zg7Ea41X0y76uCA6WJ7hmz9nOw2sYUja23e/Im
	ek0sHOunAlESisaSpYw2hV5k5HimZqCuuAB7wRGRz6LcPDF2w65WmTEt1SYLkE7TmljDqoSJctr
	ZO1/4UFSoKVIo/PiecESX5TClWPHraQjCPrarJgAXzCoYIFcXip2dRyW3CHfEZW0eyRPP
X-Gm-Gg: AZFdTZcPQjw6kzN46ZWs94IjW7Q5hGgF2/eyC5oTBIsyYyF1V1rlQPZpS4y51hrIE45
	7v8cLZKqQXdqSsCMEpJz3h/zsjl4EcP9qDSKVmnOgGIrUaK/NhZFHfxIbnX+eXxH6fvKvDibBxs
	gy+lKmrAJAygVNplWTYCXgWS2T8i9QaJlixHAmKRuZ/Ug5chsntnO9s2r36HY+TSuKgGucuF/qC
	FV4903Zw72JQ8KdL1S+PYuHzH/qvSNEaYP/Kpa249rF5Ur5jBbab2V825MJsf/MACbP8cUYB/Qn
	VAa1JQM+nCrFu8qJhWa15LVaiLImtn7xPmTSCbx/09vTztD3bEwpGCTrEa6jCuIBRavMlsqbGaL
	BNJo1kWjspQ9CHOqMCMIO+PsbqfsFd1bvOMxKBu/FrTmn1h9SKt5MfQ==
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr160186185e9.4.1798193372559;
        Fri, 25 Dec 2026 02:09:32 -0800 (PST)
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr160185715e9.4.1798193371969;
        Fri, 25 Dec 2026 02:09:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm538745025e9.3.2026.12.25.02.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:09:30 -0800 (PST)
Date: Fri, 25 Dec 2026 05:09:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingshu Liu <17868388227@163.com>
Cc: jasowangio@gmail.com, eperezma@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	byu@xidian.edu.cn, Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: Re: [PATCH v2] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
Message-ID: <20261225050900-mutt-send-email-mst@kernel.org>
References: <20261224154417.75606-1-17868388227@163.com>
 <20261225031413.95196-1-17868388227@163.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261225031413.95196-1-17868388227@163.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: KxzARJnh-EPlNSMpaa3HZv5WgFKGQMGXvY4N3Yz-Wmo_1798193373
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 25, 2026 at 11:14:13AM +0800, Mingshu Liu wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_config_changed_work() acts on VIRTIO_NET_S_ANNOUNCE whenever
> VIRTIO_NET_F_STATUS is negotiated. It does not check whether
> VIRTIO_NET_F_GUEST_ANNOUNCE was negotiated.
> 
> A device may use this status bit for announcement only after
> GUEST_ANNOUNCE has been negotiated. Checking the bit unconditionally
> means the device cannot use it for any other purpose.
> 
> Ignore the bit unless GUEST_ANNOUNCE was negotiated. Link status
> handling is unchanged.
> 
> The issue was found while testing virtio-net feature and config
> combinations.
> 
> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>

Acked-by: Michael S. Tsirkin <mst@redhat.com>


But this needs PATCH net


> ---
> v2:
>   - rewrite the commit log
>   - describe the status bit handling instead of the observed
>     feature set and status value
> v1: https://lore.kernel.org/netdev/20261224154417.75606-1-17868388227@163.com/
> 
>  drivers/net/virtio_net.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3..0e4e9f4 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6369,7 +6369,8 @@ static void virtnet_config_changed_work(struct work_struct *work)
>  				 struct virtio_net_config, status, &v) < 0)
>  		return;
>  
> -	if (v & VIRTIO_NET_S_ANNOUNCE) {
> +	if ((v & VIRTIO_NET_S_ANNOUNCE) &&
> +	    virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_ANNOUNCE)) {
>  		netdev_notify_peers(vi->dev);
>  		virtnet_ack_link_announce(vi);
>  	}
> -- 
> 2.34.1
