Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302352;
	b=lrKi5OjUf5JGscKmz9qulN/MCfPvquimb20L9Lpa5jDIvVVYji/2H+cvMPj48REgOk/v
	 VTcvoK1LiQIXJhPECHu6VbOgtpzsjtK2qMW1SYvFZ3McJ4gLFJf/vYve2mjlY+sr7rgYT
	 5XTk66yi0GsoNDOFYGXxppqUfbSABXTW2utW8FiyJ4CzRHdR10Ln3lNiz8gd7RLeUg/qI
	 z+UYlUr/w+hW9WoklVrvmh1MYF6O9NU2SnIu975EVtxh+GVg1Pn5+gtz9msQrfC3oUhNK
	 XPwklC8he1EFvRyFvkhwnU9qceKF89S6pb9BWlesC3BNg+z0s92UU3R+V7idCMns1XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302352;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
	b=H/2xzFePxERTiAA3FtWSwNct5r1O53lZGmHvsfBE3YaPReiDBpFhvye9v6vRnsWiXq7v
	 YHESqCmL26xEzLRTpQ5UvJARZhaYMMYKQirENMzo+ygC7B7SOB9Q48ZPVK1YKxmZUYl4t
	 nY62H7jDVvH3RrpK6x+kVhn9L6qIf+YSk34oJ13hKgjpsK2eQE/b5Pmk77DWT9nKKKz8P
	 ecCETnmrkS73381lhb5FKfS4eptNdpZn8//Kinr/ET0DwulErs8uTsd1w4AyKquGrvlC9
	 9DWsaBomx/xamuXAGrbBRHX+J9LMonHdsJUQ2xWFDWAg9BMY6p9xt/cZW4eFtDIOfPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hrzw3Uqe;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2D1606A32F
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 12:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F2D1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hrzw3Uqe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796302350;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
	b=Hrzw3Uqe6kL3Hcu3fJGhcriXslUbpKdrmgr6K8N7Ruytn+y2xKcUfusRXb/z6ce3ouZKSL
	YVVmsYI/MsPLhhm1I3TpxFDLiLHv8sHWMsgfg+VImu141iPoEOUkH5eC8GOk0SfM+Qsce9
	N0Q3qB97kjSNmOvzOUmEdodV1J6HHwk=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-654-q7SGPsPVPB6xuPM7PD9S5Q-1; Thu, 3 Dec 2026 12:52:28 +0000
X-MC-Unique: q7SGPsPVPB6xuPM7PD9S5Q-1
X-Mimecast-MFC-AGG-ID: q7SGPsPVPB6xuPM7PD9S5Q_1796302348
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso79299575e9.3
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 04:52:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302347; x=1796907147;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcfCdRHDKCuW+gCiQdegso9X+X4jQ2tIMBsMErdWhb4=;
        b=llEOFw4rlJuU1hJrmXIjVhxFhbrosGFdN+7CrGuSbhHFGgyHfGcRMsCGIiMgyu3q6E
         pV/7MlHSMdR5IgnV+iebx7NpL5tF/PerfglFTvExpwX+3OLhSOa+J1TviljoBlVygZWw
         zLSsI9rA2XLbAcC6VZgMRPpsgeug5gXiUbzcF4QnkRcP06vkTrtxsH/lC/+a5enm0ZfZ
         Qr/gZSpWoAeSanyMBIa9KYaUvlkB0vCKNhfjYN9eZv3BdXp9EPuvwcZlbBouTm2XjrYK
         RPL/51InINdzkcCWX+nQfe2b1oWWWTDQNSSOoElI07fXQWygcbB4Rdh917fmqcowcjX5
         F3Rw==
X-Forwarded-Encrypted: i=1; AL+hErFvNDqSVWcG9AzOC6Hm8zm8IvHvZh3BaxsKBfBLtPkSSi5bC4lFR0HGxisgd04CaNIgXOA23lcIEu8KJldxcw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+GdhYivLsyqSvvijbMQ2jRamaaPIFVrReAN4tf2O1N9OFqKqH+
	fIFazlqk6ctmPz95mEd3dq8AdjtaXhTrymmWIjro+SNsETaj0i02x4fLlbgWfyuN7+XnI4A7s/m
	M4e2fbgn599u1uuYxVrwnpDNI+OQv/lUrh8g+Y9yB3Mdkbl7LNah0XPeqa0fmo+JKDmJj
X-Gm-Gg: AZFdTZdzN0arcEG3DEtHu5zdKR+FvBrzJ9LtialBHwBbgtybuRR11QBoSJPO7Oxf3Is
	B6xzH8+EA7ArRM8IOEuIVea40izFUySeZNtkRKBb16n9oy6gq/PqtyOHHXpU+IWTH0h0wGtTNmL
	P4+hMSiZ7Nsuu5z5YxvQTk3yGi9jOZ1OFkXmH7cHPgUbcnIBJCxWokA4l7ujV1hQW3vILKxf+Gc
	+NnEurYvM08PIGKdMSp/R4AVm9P1jWOVVHENsdRRrf4KcTF4VCkc3K9ZavwCFiaoQdpdcHQj2Ob
	4rEOAlpU5ABhdX1trAkfqPohVZhcAkOv/pmSE/oWt16q6IYujcnqnVyLPK9Spv7jZcBx0m+Fz+H
	VlmDqRaN27UVYOjh0kmhZ86sxu693/EUs1A/Hg2igDA==
X-Received: by 2002:a05:600c:530f:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bb887e21e4mr847715445e9.1.1796302347509;
        Thu, 03 Dec 2026 04:52:27 -0800 (PST)
X-Received: by 2002:a05:600c:530f:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bb887e21e4mr847714625e9.1.1796302346850;
        Thu, 03 Dec 2026 04:52:26 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066414sm71732635e9.10.2026.12.03.04.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:52:26 -0800 (PST)
Date: Thu, 3 Dec 2026 07:52:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: forfortuna@naver.com
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] can: virtio: fix NAPI stall and virtqueue use
 before DRIVER_OK
Message-ID: <20261203075217-mutt-send-email-mst@kernel.org>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: g56-XzWmXzMsSGZPU9U7OeT4uKYH-BMiqg-aJdxI1B8_1796302348
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Nov 20, 2026 at 03:56:02PM +0900, Seonghyeon Lim via B4 Relay wrote:
> This series fixes two issues in the virtio CAN driver.
> 
> Patch 1 fixes an RX/TX stall when an interrupt arrives after the START
> command but before NAPI is enabled in virtio_can_open().
> 
> Patch 2 calls virtio_device_ready() before the first virtqueue use in
> probe and restore. Without it, resume hangs if the interface was up.
> 
> Patch 1 goes first: without patch 2, restore hangs waiting for the
> START reply before it reaches that window, so patch 2 alone would
> expose the stall.
> 
> The interrupt handlers could also use virtqueue_napi_schedule() like
> virtio-net does. I left that for a follow-up cleanup.


Acked-by: Michael S. Tsirkin <mst@redhat.com>

> Tested with QEMU 8.2 and vhost-device-can:
> - With the interface up, suspend/resume (pm_test=devices) hangs
>   without patch 2 and completes with the series.
> - With a temporary delay before napi_enable() and continuous traffic,
>   RX interrupts arrive while NAPI is disabled and napi_schedule_prep()
>   fails. With patch 1, NAPI is scheduled right after napi_enable() and
>   the RX poll runs without waiting for another interrupt.
>   vhost-device-can keeps sending interrupts, which hides the stall
>   without patch 1.
> - RX traffic and repeated down/up work. No lockdep warnings.
> 
> ---
> Changes in v2:
> - Add patch 1 for the NAPI stall reported by sashiko-bot. With patch 2
>   the restore path can reach it (Michael's question about callbacks
>   after virtio_device_ready()).
> - Patch 2: describe the callbacks, add the hung task trace and
>   Cc: stable.
> - Link to v1: https://patch.msgid.link/20261111-virtio-can-ready-v1-1-0b4dd020af0b@naver.com
> 
> ---
> Seonghyeon Lim (2):
>       can: virtio: fix RX/TX stall on interrupt before NAPI is enabled
>       can: virtio: fix virtqueue use before DRIVER_OK
> 
>  drivers/net/can/virtio_can.c | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> ---
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> change-id: 20261111-virtio-can-ready-85cefff06a84
> 
> Best regards,
> --  
> Seonghyeon Lim <forfortuna@naver.com>
> 
