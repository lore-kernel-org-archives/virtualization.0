Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907774;
	b=NcKdajv3xa/qtz2kE/WXWCg9fjbPAOs3gNXNsniVfyX5kHIrSQGHQYFg1c9VLX8QBoOR
	 2Vi+S8ima0t7D2ytq9+9PwdKGklPBj3gz6QyaPiOrR6r6/sqet92r6yKZ3vRnr+V1erqq
	 1Y/gjEnFqyscbgsVteHo9FeVGKCcaBiRfZxQkQO6r3jH1O5X8LTAiEl18QL2veUdWTajV
	 ESszdhCPy4x//W8FFNi0N2ZNFaOcqKxyKeX3/p6OR+LhMccPD/Nck8L4y+DQuxwsRV2Cp
	 v0W9CbrQ4JTDaFeb/H6GmOF20YKOed+acHx3fa9r5nbamkr3uFN9T5DLv2511LaReFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907774;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=YYIkUefn7ycP+KBH1jHMUMKBhtnpBlLEcnB5gtrt0Q0=;
	b=B2tsrgnlnOmqkQlsCbLYYtEB71nuBbx0XxAebQRFHM1XAhQI8ecYd56BgLFDGPWBL5GG
	 b69KC6L7LGef1htHcWtTHvie2Ly6hhf28wWDJJLMycuIzu6gu3Y7TL4aZ0/MM5eBKgsQU
	 le8Htr8Y+DNLxW1SRqT8NhLxd9fsmIqnOn81sdohigu1eJMnuHRdFAl4j9qDoNwLPkAVh
	 nV9sMhA6xm9AhyNwXqQCr1Jz5EfZwwTXe+gYCh1b/n8TPv4eZIX92c8jvV3TyUJYJZMl1
	 N0UfJBLjFVkApxY3GfnFgNExeizxWoQtHVd8izUqsj/iiYdQtKrot6hJPv4tfsBP8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bMz4wFtL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB801606A31A
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 13:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB801606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bMz4wFtL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907772;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YYIkUefn7ycP+KBH1jHMUMKBhtnpBlLEcnB5gtrt0Q0=;
	b=bMz4wFtLScjoguAlHNDUeBUEq/Me0yRAdJRDq0AbrfB4JYLQ2tG8Y6GOLRhd+K3vwIZPl8
	hR7gGl3HILcpZi4NylKUz9H+SWSCZZRhdQWtVznJZ1rvMbOHqnl2VhSHPmvYD34KDZ+UZB
	Q682Ax+tPbO2Y3qfwxq6jKaCZDbpVt0=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-523-X-J4JX4zNWyrsHYtrRIdzg-1; Thu,
 10 Dec 2026 13:02:49 +0000
X-MC-Unique: X-J4JX4zNWyrsHYtrRIdzg-1
X-Mimecast-MFC-AGG-ID: X-J4JX4zNWyrsHYtrRIdzg_1796907768
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 672781889CA2;
	Thu, 10 Dec 2026 13:02:47 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 502D6C08;
	Thu, 10 Dec 2026 13:02:46 +0000 (UTC)
Date: Thu, 10 Dec 2026 08:02:44 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>, virtualization@lists.linux.dev,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] virtio_blk: restore the cache mode after a device reset
Message-ID: <20261210130244.GA265824@shajnocz.csb>
References: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: bNu7M70_H9RNvCjL5QIb-mXpkeEkqkQJuOugGj_gWG0_1796907768
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 02:32:39AM -0800, Haishuang Yan wrote:
> Writing to cache_type changes the wce config field of the device. The
> reset on suspend or PCI function reset reverts it, but the queue limits
> keep the mode the user set. After "write through" is set on a device that
> defaults to writeback, the device is back in writeback mode on resume
> while the block layer still sends no flushes, so fsync() returns success
> for data that may only be in the host cache.
> 
> Write the mode from the queue limits back to the device before the queue
> is restarted.
> 
> Found by code review. Tested in QEMU with s2idle and function reset:
> before, a write and fsync() after resume reached a writeback device with
> no flush; after, the device is in the mode set through cache_type.
> 
> Fixes: cd5d503862b0 ("virtio-blk: allow toggling host cache between writeback and writethrough")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> Tested on arm64 (TCG) only. Hibernation was not tested.
> 
> The issue was found with the help of an AI coding assistant.
> 
>  drivers/block/virtio_blk.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>

