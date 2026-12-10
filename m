Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936081;
	b=P2eht2r4LzCgRVif+yNnBVEb+QWERvVpjfbJB1kP4R/5YDUIIANtKifE6YmhpasOTVp0
	 8PqWIpY6TN669AbE777AuJsu+NyXe5JYagV5H2IvlFmekBqjzPvyquaD96EGTI5Rx2QUo
	 jPXsUOWabv0I6vKcQAdP2GdUq4dM5M+cV1BfU7xlAi58BfAZBqPNwwd8AC2TdmS3Nf2u0
	 OUqld27iyG4/Ibh8TOpM9VSX4/RhZv6DrzRB7gDE8PM86VwwPtXB0LbhIbdHFOCBjU+qq
	 TkF2HJzq8oWsz66cim3s5wo+Nut8zL8IJtTd/DclJN+jXV3yXM60zS98YF5uT3y1fAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936081;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=5tTZVMU39HV+DgzkTHrSmBPKB37suH6AuugiPio7rJM=;
	b=Iq2V92S3EtYvLqEaR1xfq/kJCw3UzDNXJnmIq6oiL7nr2XlQKsQtfu0BJoL5hC3kgBPt
	 BKjZyKntcukIcxIY/8gSKQ2xLwv8hE+SM47hoev+q6ceJsZlW6kiDerT0TniWjCy2Z198
	 2H/pf/yV1B8ueFl89ATUWvIrcSt1F9e3jj0a/VergCqFDrs9fntzBqDSe2kUGJReUJd8w
	 Rj971EsnzmJpA6CK6Q/CDB5gtPzWAZ55AffD7JdNBD62XTOf7EJj1Du3OC9klVC9lPIu/
	 Mvlf8eJH6KyDTvSnn5VygcbK27ufOdcc/4WFMCskZlMseMtrMID7QmalDfeKrCY8nOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VJSPjEBg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069B8606A329
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 20:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 069B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VJSPjEBg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796936080;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5tTZVMU39HV+DgzkTHrSmBPKB37suH6AuugiPio7rJM=;
	b=VJSPjEBgqbyZP/JtYP6wqdkcFaLP5gT3ZzAhc2anRVZ8wOZvz6CxRDvDktQeRbwtaeD4xe
	JYShbdu2nk5HwLsAaQuiclKUuognoE53wPqktue5AiLNbePX0rfjXJs5J8sIJqXTcz0lj9
	sKFAe/QIty+YmH3RNSEnb8TA0byqhDM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-167-eHq5-JqbMbWmV3ZgsUrcMA-1; Thu,
 10 Dec 2026 20:54:35 +0000
X-MC-Unique: eHq5-JqbMbWmV3ZgsUrcMA-1
X-Mimecast-MFC-AGG-ID: eHq5-JqbMbWmV3ZgsUrcMA_1796936074
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4D9B0195604B;
	Thu, 10 Dec 2026 20:54:33 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7AA8C1956086;
	Thu, 10 Dec 2026 20:54:32 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:54:31 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org
Subject: Re: [PATCH v2 0/5] vhost, vduse: honor IOCB_NOWAIT
Message-ID: <20261210205431.GB401640@shajnocz.csb>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: Ms_wBo928y5jn-WR5yI4Dp9aaIQrAXorYbdWUPKA3Us_1796936074
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 11:35:48AM -0700, Jens Axboe wrote:
> Hi,
> 
> vhost-net and vhost-vsock IOTLB message reads and vduse request reads
> only look at O_NONBLOCK when deciding whether to wait. Treat
> IOCB_NOWAIT the same way and set FMODE_NOWAIT on the device files, so
> RWF_NOWAIT works and io_uring can attempt these reads inline rather
> than handing each one to io-wq.
> 
> FMODE_NOWAIT covers writes as well. Patch 1 fixes poll never reporting
> the vhost IOTLB file as writable, which on its own keeps an io_uring
> write to it from ever completing. Patch 2 lets an IOTLB message write
> be done without waiting for the device and vq locks, and patches 3 and
> 4 then honor IOCB_NOWAIT for both directions. A vduse write doesn't
> wait for anything as it is.
> 
> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> ---
> Changes in v2:
> - New patch 1: report EPOLLOUT for the vhost IOTLB file
> - New patch 2: IOTLB message writes can be done with trylocks
> - vhost-net, vhost-vsock: honor IOCB_NOWAIT for writes too, rather than
>   have an IOCB_NOWAIT write wait for the device and vq locks (Sashiko)
> - Link to v1: https://patch.msgid.link/20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk
> 
> ---
> Jens Axboe (5):
>       vhost: report the IOTLB file as writable in poll
>       vhost: let an IOTLB message write be done without waiting
>       vhost-net: honor IOCB_NOWAIT for IOTLB messages
>       vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
>       vduse: honor IOCB_NOWAIT when reading requests
> 
>  drivers/vdpa/vdpa_user/vduse_dev.c |  4 +++-
>  drivers/vhost/net.c                |  6 ++++--
>  drivers/vhost/vdpa.c               |  2 +-
>  drivers/vhost/vhost.c              | 42 +++++++++++++++++++++++++++++++-------
>  drivers/vhost/vhost.h              |  2 +-
>  drivers/vhost/vsock.c              |  6 ++++--
>  6 files changed, 48 insertions(+), 14 deletions(-)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261207-nowait-vhost-4c67e8aae842
> 
> Best regards,
> --  
> Jens Axboe
> 
> 

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>

