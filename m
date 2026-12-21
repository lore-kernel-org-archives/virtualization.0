Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869183;
	b=QW3K/qSM9dVHUEtaqN5OCyyfWbSUFdUN1ZWJ6S14IAp9t+MlfQotTSZGfADrJbxhQo1L
	 pincpnZnpjMOLseM7rBCJjqDZWzrGN91ediJAaUxuqHbAHl69yLGd19lWv1HIiBH4RK3w
	 9pZrUMiXuy7xuR7SEuSiHfGO9/XJh0K4lY46b+N4NZzGW9KIfEh5jcl4+VdHUKit7p/uA
	 w8NDzRglUIbLJ2eiYx1cwGvjYy7Khe6lFVluYplmeDFIYzhLI0B6kEI1+uX73O1HiEtbZ
	 qm9V2xBEL+X9U8DgXaACaiBlDrWCLH6PU0ols37L92D3keucx1LCH5YF0WIeaTQBwLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869183;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
	b=JVWJ91gUnqBHKAXxq12zYs82hP+ggT7TyhLLVeyu4nuWHMDqYgfwXDW7Q2Vo6UwDzjRj
	 jOe1ffPtiXZn+yzx817OKKrZSIwrUHaGJRwGM7a96L560GngTwZVKqqJKlynpJs9mR2QP
	 XlMmldK6X/O/T6y3aSOqe/dZrTT1feKohznoCSRfy4Jrr4FZC31jBVPQBXqClz7QcNC1B
	 ZLo062zel0s1iooMGD8Ca1/e0BBvPC/Zlpc5JR6glAz4zcveKdAGwTD0ZtHlhYU5JQdW8
	 Cdee2WBpHr2TYSJBc1EnJkZhNK7EnZ/mWyBaHRG7sjq7PmWSXiikPI9NpLjPDp89zkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QymWRBLL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2A0606A337
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2A0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QymWRBLL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797869182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
	b=QymWRBLLKG7Y/kYIfqO3zDGBn4Izd0MeOEiXWIbMY8RYqJfr5tbZiioJ8VbMB9E5sLZYdb
	7NkmjPn8QKQdyYZG5trTFp3XoJLIpyqK0tYTb8+HHNjFdR2e/Q6SSZw3WevTprIs8sUBRS
	QnFuluzz64gx8qq6/TtKi84bYWuVUiM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-bmCZRM62NcWiYIJaRoL6yg-1; Mon, 21 Dec 2026 16:06:19 +0000
X-MC-Unique: bmCZRM62NcWiYIJaRoL6yg-1
X-Mimecast-MFC-AGG-ID: bmCZRM62NcWiYIJaRoL6yg_1797869178
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc3915415dso39753605e9.2
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 08:06:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869177; x=1798473977;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
        b=ocTCkwxASU9E35E7a/eKEZ1car6GF1ba+ZGhGmJ4smXZvCwwPvzIw4vFDbmY8sAULN
         v1rDN4VZl3XKr9t5RMchwM8i2JhtlRkr7H07ew6ym2mSrBZcFEUEBkaLfQKcUrP52th+
         pIIuZThxaEDHYbBfTR5U3T25Qi3i5UaqS1p4cFo4nJ/xstt2UjAdzauVJEQBXOxbC/KS
         9rjS/HzBWt3q/ltUFRCWWmCT81zD5mGFg5ImQb7PHnOAKvf4JNO8yly4UbzE4KPfQx3m
         8zTUuyNH23xYnngrNQw0o8W31kJqUvUucm73IGzLhvxNRUvi1WOJBDixbOMtRWse3vd5
         hAcA==
X-Forwarded-Encrypted: i=1; AL+hErFs1v/cTWU17hSRZs3fAsNhtrQ7ugIDVsrRHpUIPG61uQbZkBcfrPgUSFobSxJ8MxFas+MTRD4bfywjOJSrxg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFkcNae/toX67WN+zzya0aefvmhHMJ/W0vLQ2D5nHpaTkbyfdcy
	sRERZ/9kN9Yx2s+5wXgs7qTXfQzquYMfmW3IyGKICHEQgOQ3U6lXIxDt+GX9UdUt6UJCfPHBHEe
	kC+Y76fyEprdrix18ZNHf/t2mNAxF5fKmAyjx9yTqKLulkM0sj+QuhCc2OPpyVpvuJZe1
X-Gm-Gg: AZFdTZcCpRnSWL9MOlOCY46f8Nus0lE930dSH4BVPgVVoi46KcjDA2Teu2IhyHY7nYA
	pzWiKhTSyTP8xrRH7Rhb1WGR9mBpXEZ3uEIhmf9GAhfIpEUHpWxVEaPZr619DV+X+bXpKKe/HzF
	cez8sdch0CxNSBXKt9I/QKz65i/ymAILgmIHXiQtQF8kDibs63xPKsRuKPRiyG817+eB3aWJ9nR
	GBJQU76IfyoQfmTHNUgLNyX+wpk8VI9jlj/CXYvQDVKX8EAg0tlLSH8eZKWx/kv1XS/C5gKJyap
	EyfYybQ6V9ejVvQFWuyfOqXR2ASEUpObfwRzL4XU+d1et25oZH37WjKmFQlnOPrmNX3OHgM4sc5
	wVGjf54KiPzM4L9ZdTpx7IId+GfVAoIxEbnsC0snz0jKqLvI39YwT3A==
X-Received: by 2002:a05:600c:1989:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcbbff219mr26465705e9.25.1797869177478;
        Mon, 21 Dec 2026 08:06:17 -0800 (PST)
X-Received: by 2002:a05:600c:1989:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcbbff219mr26464785e9.25.1797869176924;
        Mon, 21 Dec 2026 08:06:16 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm191445125e9.4.2026.12.21.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:06:16 -0800 (PST)
Date: Mon, 21 Dec 2026 11:06:13 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: James Widner <jameswidner2@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>, virtualization@lists.linux.dev,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] virtio: validate admin results and clear
 migration buffers
Message-ID: <20261221110418-mutt-send-email-mst@kernel.org>
References: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: M5On71X8aqRXS4Lr7cns-5Tv6fguvZSf2UeKLRf6Rds_1797869178
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 10:52:39AM -0500, James Widner wrote:
> Patch 1 checks the length of an admin result. It returns an error if
> the device reports more bytes than the driver submitted. Patch 2
> clears new and reused VFIO migration buffers. This prevents old data
> from appearing in bytes that the device did not write.
> 
> In v2, patch 2 also syncs the zeros for DMA and yields between pages.
> It accepts a result that fits the submitted buffers if device state
> grows after the metadata query. The code in patch 1 is unchanged.
> 
> I built an x86_64 kernel and tested the VFIO save path in a QEMU/KVM
> guest. Five cases passed. The test checked an honest result, an
> oversized result, a new buffer, and a reused PRE_COPY buffer. It also
> checked that 5984 unwritten bytes were zero after the device reported
> a 6000-byte result. I did not test physical virtio hardware or a
> noncoherent system.


This is not how a cover letter should look like.

What is being achieved here? Why? What was the situation before,
what is it after?


And I have an allergy to the word "honest" at this point.



> James Widner (2):
>   virtio-pci: Reject admin results longer than the submitted buffers
>   vfio/virtio: Clear device state buffers before DMA
> 
>  drivers/vfio/pci/virtio/migrate.c  | 57 +++++++++++++++++++++++++++---
>  drivers/virtio/virtio_pci_modern.c | 22 ++++++++++--
>  include/linux/virtio.h             |  1 +
>  3 files changed, 74 insertions(+), 6 deletions(-)
> 
> --
> 2.43.0
