Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409084;
	b=qhXKOpdneil6RcT/4RTFKhVUN2MN3N4vDtQ5cgj5NC3FJJ0InsH705RhnB6wcfK8prMq
	 NijxO5sgp1JBos3HD/xM5Qv9qb+PIfUyOaiOm/57F0c2+wOHY2NMABVpFD2PSUoSKIzve
	 iLKCEFhwprxz5hDseIoeJqd1K9VX+7rUpcWuCC4nxF2h1C7JRovXGEgt4u3pxaAgcqra3
	 u5BVHFuzl5zxsfh78qAMAKUg5panyJWi0JVfDaIHjrkMOfwODnz/B2jNgg3t2LXFTqxSC
	 y2g63CChapP97u8/P+vJ/gb3B5Pew10yo6jzlN1HnGreA+woBRmOC+s/tPRZgdf88nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409084;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
	b=q4KRxtJxIrh9YbJPnJfPCrD5AuhLOFhkcswYFZ2nt0s+XlIwThFo177b+ZU49JhLnTrK
	 DWB31/2CY7gOvVassudLjtwWBbQACCElkR9DzFVGKsa5gRZ4xYZ6XdfbLzZlE0jQCqjFh
	 WahuXfQUzRmsq7+nq9IWG4VElHDBsQAnLglsqgseQl6FDoWL9qc/9ypujTZPm/a+KCn2y
	 pRyytShd039J3g+vH2gzIKXZHpxG5QUHBMt1ky7K6zINXoJzxtev/cq4bd83yiY0+othH
	 iToauOLkaB46jJSgV9sRvjVjvA4qba1pall5QHLJQ9VsxFwcTFg4Vlk1u5zX0PRKsRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V3vPVRwu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A8B606A321
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 08:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A8B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V3vPVRwu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
	b=V3vPVRwu0sOI+mWIG/kpLLr/3BQJsjFL6cQchAr6vtbAm9mt1LC/Uh3bWsUocoCKqDQ1TI
	6DWNrvdjWO5m52qpmZzw3UMAM3ukOM8h/E0oiLyjNFxvu09yU2PXw6x/5xR4QD1TdwDBQK
	2g20HBmtlrw+aOWysPR9umj9bHj3cXM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-554-osZNyP75OoalsuBHz_uA2w-1; Wed, 16 Dec 2026 08:18:00 +0000
X-MC-Unique: osZNyP75OoalsuBHz_uA2w-1
X-Mimecast-MFC-AGG-ID: osZNyP75OoalsuBHz_uA2w_1797409079
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso15603425e9.2
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 00:18:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409079; x=1798013879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
        b=Q94vnNCYio+EwQ6jvYv/D37o6WQC3/XiHeVFYcO0yUt6U6yhN2H2mTIUcv/Y7Shs1U
         G01mP6anoezP2jcrVOL+3UMUX1Z9tKOPj51Fsqcxd/b5nWp++MpVLl5V1PrMOJuG4g5U
         /QWMQLGqdnrU85JBaFOoYyFCcwRtJZzNaYlD11m3nlD6n+SoT4M0XFLyIIf9VlzAmT69
         tl1rH/B02QIRX+QaUgCtymG7zm/O2luAv45ETcqxAViyTdcaS4qy9qwXuaS2gWfbdtdI
         DhVXaSqHm5wiN3LVOHH3x1lRhVqLp6myJm0t70/B/3kJhV7wSmw/SBQxv6PUJvKXvNCT
         S6AQ==
X-Forwarded-Encrypted: i=1; AL+hErF1X2gLxYSWXnCgaXwO+3EYZrFXoCzzNUZkkCe0TStj5k3ZMrmARxI879kU8l62J73i/JWtFBSN2tZyUSABow==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCUIWF5NNw9wUmXz/jx54IlANv1w/Ru4SEtSB1WEEbpcXZooE9
	tTm66uZ7IBYKlkDXuIjcC3j6gefgSw7yDsbArizA0Lo6IBPYzIflP2QK2dzh86dYDnqPM6iy9/p
	HvA21UiqfIVRAqz9wRP2DVwBwKDgYZqs9NRhDHBb2lx0wk4xAWv5K9Ppym9xYjFWKxdk2
X-Gm-Gg: AZFdTZcKCWo5jPFETdbgNe4paG26UY4tvCKo1/+ceFCzm+ndokwP0p5j1SX2OlQyQPQ
	EYEiN+SCn9V7CS3y4fka6voi8qQAnVLcIt9e+AyXw1bVHlFSla3/x5STNBJn2uKoztoZV9G7oW9
	JcD3LRkPqovUi5TnugM9HZwb4o7kuu5nlO0yLKbeKcdlmRW5SP3SLJ6yO9dy/L8MBd4WWzyxuET
	Pn53pJoMypxoQkpeIzCNP89PJvetpYKuvC/e8s+8j4wlsV4AwPxpdL6lib/dn3P2A95OvJMfe1X
	bfWIEBf5uK1b5IpDGG/vAo2ltlz/gDJkcs7xfod8ppOtYE7fJMok3gWAz2e2DNmbc9jpux6dDiU
	V0DolS1MXzKvfx401wrpKcZ/igEgARviHCuCGpIkCqaSkgV/NfytI09fRWix+gA==
X-Received: by 2002:a05:600c:6610:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bd92bf739dmr33467485e9.0.1797409079427;
        Wed, 16 Dec 2026 00:17:59 -0800 (PST)
X-Received: by 2002:a05:600c:6610:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bd92bf739dmr33466905e9.0.1797409078956;
        Wed, 16 Dec 2026 00:17:58 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm118813935e9.14.2026.12.16.00.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:17:58 -0800 (PST)
Date: Wed, 16 Dec 2026 09:17:52 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 1/4] vsock: allow SEQPACKET for local-mode same-ns
 loopback
Message-ID: <ayJJIhfmyZRtZVfc@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-1-c9a98e4aeb34@rbox.co>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-1-c9a98e4aeb34@rbox.co>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ZP67SeRBuZtLNEcVPTmRok2N79C8JfqdJNYb44auwHI_1797409079
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Tue, Dec 15, 2026 at 04:58:48PM +0100, Michal Luczaj wrote:
>Since virtio transports ns support was added, SEQPACKET socks (unlike
>STREAM ones) have only been allowed in global mode; local-mode same-ns case
>was broken. Flip the enable switch for SEQPACKET. The actual ns-to-ns
>validity is checked in vsock_net_check_mode().
>
>Fixes: a69686327e42 ("vsock: add netns support to virtio transports")
>Suggested-by: Bobby Eshleman <bobbyeshleman@meta.com>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> net/vmw_vsock/vsock_loopback.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

