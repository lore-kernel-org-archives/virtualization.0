Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524535;
	b=nHeYnQ93OakBdcDsNrO4FkELWR6VZYBmg+L1GGQ17KpqpI2RsJlJjYJH3XPK6zU5hkF3
	 z88ixNMtHUveP+XJcGvbwhzzR7hBq8XeHi6088ncCEokXHPPY6rYPPYzA9Rv4IV97sPcQ
	 xxSeb5vsFhT5sSkNxrbX5W74lBdoTigNuT7zah18u++Bz64Vmiie65IlWcnlkJNXVnzZW
	 ImBfa0q10rDXsJb/KpUApAZpXhXuWVrnvyR1mqrteZhTB2mYAeS2crkviZvF5sA0yXLab
	 udmhfrBJgGiqw03CJMmNvZqTWDEmnYTqmH0iVNrRvHZWw4bAfYtzZYEi9aUwFWODJmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524535;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=VZAOFxxR+K8Wz2smxWEtDy9iDB9jQ+kXElcsmHCe2aY=;
	b=F/tu66/+gatpX6S714ltYe2r+JX8CgZGVVVe7efZC+twh6iR3O1GKzndNhNZWBFKohP3
	 OWea46DjgdtMZEOEawoni5jdaiqQXS7OMI2/2hSIvAxzWVrsQKa6AozlaJWub6dmb5p26
	 zzrG+nW8YuwXt0iggHFa18fGYp522NFpQUarZMMsr/DEscXV3vVPo7DnRf+iZ9rwvK2Ff
	 k4kwayyw//wQrG88658unemQ7cnBlQLl7LxlBOHoH9U0L2eq0H3agpdURH7zUGhRYhWHU
	 68hXEpXrsEsbhpTXaYMfLD2udKoKqy8WOfLG16RZj0A78meSJPkWKsiqUaqkX4cELyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=boenHLwc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08542606A32F
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08542606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=boenHLwc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524534;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VZAOFxxR+K8Wz2smxWEtDy9iDB9jQ+kXElcsmHCe2aY=;
	b=boenHLwcbmQ6Us5jPyM21tFI5BlVWKNT5B8y+Hxlah0YNeS4thCFtStB+mj8EUO1PDp5dz
	NQ8z7naipxaJioJ7wpStHnVR2dJI72ttyTe2eCUGoLBINgmn7EMbAadma4HnXJaLEzU6wC
	KdpsGBbVq8xdkVmW+k79Ft0/cGa8KfQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-653-4Ml7UmoVPJ6WA3EC3p6dFg-1; Thu,
 17 Dec 2026 16:22:07 +0000
X-MC-Unique: 4Ml7UmoVPJ6WA3EC3p6dFg-1
X-Mimecast-MFC-AGG-ID: 4Ml7UmoVPJ6WA3EC3p6dFg_1797524526
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9393B195608E;
	Thu, 17 Dec 2026 16:22:06 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1DFCB30000E7;
	Thu, 17 Dec 2026 16:22:03 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: Jason Wang <jasowangio@gmail.com>,
	kdutta@redhat.com,
	lvivier@redhat.com,
	Dragos Tatulea DE <dtatulea@nvidia.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	Yongji Xie <xieyongji@bytedance.com>,
	Maxime Coquelin <mcoqueli@redhat.com>
Subject: [PATCH 0/3] tools/virtio: add a VDUSE virtio-net control virtqueue test
Date: Thu, 17 Dec 2026 17:21:58 +0100
Message-ID: <20261217162201.2446502-1-eperezma@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9vmLIA4O-4YJxPB2q-JqnpNwqPyn5iOhtWi9oo6PXSc_1797524526
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

This adds vduse_net_test, a userspace test that creates a VDUSE virtio-net,
binds it to virtio-net through virtio-vdpa, and checks how the driver uses the
control virtqueue.  It only uses the UAPI and needs /dev/vduse/control and root
to run.

Patch 1 adds the harness and the basic checks: the virtio feature allowlist, a
link announcement being acknowledged, and a device that answers every command
being removable.  The test negotiates VDUSE_F_NET_CTRL_VQ and fails if the
kernel does not support it.

Patch 2 holds the acknowledgment and brings the interface down: the close path
must not wait for it while holding rtnl_lock so the driver can recover.

Patch 3 holds the acknowledgment while removing the device with "vdpa dev del"
or unbinding it from virtio-net: both operations must complete instead of
waiting forever.

The test prints TAP and skips itself when /dev/vduse/control is missing.

The tests apply on top of
https://lore.kernel.org/lkml/20261217161629.2443530-1-eperezma@redhat.com/

Eugenio Pérez (3):
  tools/virtio: add a VDUSE virtio-net control virtqueue test
  tools/virtio: test link down with a held link announcement
  tools/virtio: test device removal with a held link announcement

 tools/virtio/.gitignore         |   1 +
 tools/virtio/Makefile           |   7 +-
 tools/virtio/vduse_net_test.c   | 781 ++++++++++++++++++++++++++++++++
 tools/virtio/vduse_net_test.rst |  43 ++
 4 files changed, 830 insertions(+), 2 deletions(-)
 create mode 100644 tools/virtio/vduse_net_test.c
 create mode 100644 tools/virtio/vduse_net_test.rst

-- 
2.56.1

