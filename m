Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246757;
	b=VByvQwv8n4g5UIcQNQBYpDTB2uMrU8VWWf1S6g2P4TEgGwOHL9FnGERpymX4MKSWRXw2
	 KXyXdzenaVe+hAa34mr2pD+kPFfbl6mVsz5hPIfjHI2+1wQwLO8R21284UwSZS15fTuEr
	 JfkNycLsE9mUTGf0B5xsT2e3IZCsGZtQv/izhmqTpzH9HZ3/xfgr1tVswat65m6uScMrl
	 dNBxMqq0GCUpu7kxQnU0FYNyGaSETz02Z9cTk8DiKrHghnjniTzNok5sNcnPCIEhbJMiX
	 +2ekvxXLhlxhHgA3TOLmQUXVG2r6zlXwHq7Q2NPHb/+X+XEBtqOjeE5j3YGfAobRFnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246757;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:X-Mutt-Fcc:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=Z/DweCXBJ9+KSD/YPF2aZZ46sXXalokexyB718sKblJirNn7jfTLyeGppNMN240wGjno
	 m+h5NYQA8MGyG3XQdfAkpmZD5KkFr4KcPar2iMYndclLKiFNx1aRb0nRxqjR65yX4oF/r
	 DZx28swRDn+Qa924Sx6grFLIv3zJTCrsBdhN+LWAWV1a5ryZlryDwr+Ww8pHZxm7FY/St
	 6afoBY9+PZYAK5iSI3PRHdWjvJTYoTyzrpNnPEYe3/fhe/OVKIVrkxdnhcQUceABdQxCM
	 C1KclqCtBXFKDuBPpNjink7twXG6azHvEetLJe+kyH0SsyLW50Im6UNB86zoUGeo9MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZaysQHj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.137
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAC5606A68D
	for <virtualization@lists.linux-foundation.org>; Mon, 14 Dec 2026 11:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZaysQHj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C29B406AC
	for <virtualization@lists.linux-foundation.org>; Mon, 14 Dec 2026 11:12:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -3.575
X-Spam-Level:
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YRWFmWAbCUBk for <virtualization@lists.linux-foundation.org>;
 Mon, 14 Dec 2026 11:12:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 85F84406DD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797246753;
	b=B3qIwDlpGJg93s7g+CfSaBNC0avoZBlkP1ibJsDEWWQwd/FQx82u4O8sNpEcPgA3JWy0
	 ybrkTvHYjeEbL0XjIBC6LJgKPkPr/cT8ypFjWaQ8A0PYygIVkXV1C9MBqLnsB3bxgmJ6H
	 V7ou1MHylRjczhYPi4+h7p/ovMYAccJ7PCNQH6EYdyuxh9xnKdws8AinVP3Dku1T+fdRE
	 VYBFhszCCWW3Th2XudFY4rckexj2Tn1vHznGrjav1rssaO/JJ26/w/zs9s7I7QgOXEHdO
	 ETIa8XdV+aIXDJzarOsomoA+b73DKsIuAxffHw/h4bLvp4/YiHIDibr/ZgJEEYjQJ1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246753;
	h=Received-SPF:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 X-Mutt-Fcc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=E+zWVK1s2OBVsGJOC/sm7eI1vKuSf/dSgwznIbKFnfNc85xzzp8pWHMXggaF/s6MbMOe
	 b0kp0t5xa6WcB0wsuvmKSvJic8qBAYXUiz1e7K3XFRAvqQKP4whR23rW9YWi0tEST61eY
	 Y1nhfqMiD5AeYfF0I46bbJkO1+vEg3DpftGXSN/Tqevy7lbb9sVlpNKSMK+OKkj5fmrl+
	 E9LXlqpelq/11lmFpt0luZBUZe02DF4kobhrmuzPhNU/2fzycCuEXaM/mJSyIQ5ix5JfJ
	 dwaY5CHR2EhQcPmz89qv54115wIYNGEbHOMQEsvBOn4fgTZqh2NevkP5B/EAm5IdaTw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZaysQHj;
	arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=mst@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZaysQHj
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by smtp4.osuosl.org (Postfix) with ESMTPS id 85F84406DD
	for <virtualization@lists.linux-foundation.org>; Mon, 14 Dec 2026 11:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246750;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=VZaysQHjzDkrXMi3F3wPN6VPEQv4vvuDckYPWi4S5yhKyG4mdBIm5/61v3sORIeacMgIHZ
	NcjTbvN6X7W+jw9RC4YpF39zM89tibDxr5f73yT/XiqgTmAnNEeJFy2cZd/rVlsJjaY6rE
	T4jSI97LEW7oQhWSG/2asXVGir7nMjI=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-59-1KPOfEpYN5SY_Ogos0DqCQ-1; Mon, 14 Dec 2026 11:12:28 +0000
X-MC-Unique: 1KPOfEpYN5SY_Ogos0DqCQ-1
X-Mimecast-MFC-AGG-ID: 1KPOfEpYN5SY_Ogos0DqCQ_1797246747
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso28639505e9.3
        for <virtualization@lists.linux-foundation.org>; Mon, 14 Dec 2026 03:12:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246747; x=1797851547;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
        b=mI0HSqUP1MZIAiZ5D9aGNONQOzcpRWAwJsH6ZUMY8OtEAuVa8VAIjLlkZQHs90EUfl
         Jd301c+R+jYyYl9tgI1J9CysBQ8UcE5kSRPZDyOqVsK+zFKp2zMCAX4YK1ZtRXOqEB+F
         S91/9VHQ5RAr47KbG8ay1NLXVa1Kx7SxYqiwtXQUyeF6iQth3dcc50obziS5NmwwL0X6
         8PQsCvZVdQAe4l+R33+y/DJih6HOsA8hotvPJTkGdqcQeekVziyH7jyTCjELblU0U1Db
         /PspEA+BjME4LzKOn/59Km6+tUcm2Aj+u4NksO1sP4i05jFpBmPJ7DaoM3valrw9Usdc
         8Lww==
X-Forwarded-Encrypted: i=1; AL+hErET0ZK5cn2te2KbunIYUi/5vkl5TEUyY/z1dQGL43TM07yFq5yNoS3/o7nvA8vUmPKUJ8yDS0bsYLG6IGmUCA==@lists.linux-foundation.org
X-Gm-Message-State: APuU4Z8OC57VZboXn10ZvQuDxxQ/xQpSLpJLFJ5fS5g9aINMIvYPtgZE
	8BoCGTivFx+IhLxnCueAn1MPuGhefp1X0Nvxavpw1kgSy9t7pO/LN6Xh3uVW526WzVvY13tjCZr
	RL4/DZlYgb5Q9hbN0soiCKYnrz0kdkLbYxQyCwNVZRIDw1rR0zovCnq73PTvY2cIGWN5BgzIe5g
	DpaENaVZc=
X-Gm-Gg: AZFdTZe6Es5ThJ8SPOHvyp00umvkQDGt0aVVfzVCHV9c3tZ1jo4bsWFDlTNil8BJ6dq
	l2DggeGFFKf6HDhsMRxJ9lNuQqI+zFJs0bREl2OyRf/FPiQk+vJ3xyv+AV4v/qMEu87fb8xQF+g
	NCt6OxXRe05YDM727HaRt1An5ryNY1MjNmlb8C5+qJjHv7H8qWMTK6TFgv4HTaeCEzkNxcmIGwv
	NHTxovqowRIESi06OEYXzs30aEy4mZs4mfGjawbVT6YfoOj28TcP1+0ce8SVcBpg03x3k+SFa3p
	eB7Ome3+JtAXffQV3f7wRFkcHXUDVtEmVJiCcCnHgqNmy1hO+jEih4xFr9gt9hjW0Ti+V/9J9bV
	AQpJx5XQRE3rAChMpKFBbaf6uBoY+dygJQoYj+KfolA==
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112516695e9.34.1797246746831;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112515995e9.34.1797246746239;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm250420455e9.6.2026.12.14.03.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 06:12:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	alexander.h.duyck@linux.intel.com, dtatulea@nvidia.com,
	eperezma@redhat.com, fangxy@xiaopeng.com, hruben@meta.com,
	ljs@kernel.org, longpareto@gmail.com, mst@redhat.com,
	ndokutovich@gmail.com, nikolai@kalinidze.me, oss.patchbox@gmail.com,
	raoxu@uniontech.com, stable@vger.kernel.org, vladimir@dfb.sh,
	xiongweimin@kylinos.cn
Subject: [GIT PULL] vhost,vdpa,virtio: fixes
Message-ID: <20261214061223-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Wby5bPvt36XlcB67Rujd8gN5WAKcuizcbpB0cdN0jbY_1797246747
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 4d74498026f88e542cee8d8f95d6dacd8815e03c:

  nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails (2026-12-04 10:41:36 -0500)

----------------------------------------------------------------
vhost,vdpa,virtio: fixes

A bunch of vdpa fixes, in particular for a regression that made it in
-rc. Pls a couple of fixes for very old vhost/virtio bugs, but
the fixes themselves seem rather obvious.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Dragos Tatulea (3):
      vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
      vdpa/mlx5: Increase the maximum virtqueue size
      vdpa/mlx5: Don't flush the workqueue under reslock

Fang Xieyan (1):
      vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Michael S. Tsirkin (2):
      virtio_ring: add virtqueue_enable_cb_delayed_max
      virtio_balloon: submit reported pages as individual buffers

Nikolai Dokutovich (1):
      vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc

Vladimir Petrzhikovskii (1):
      vdpa/mlx5: Bound the KLM count of the user MR

Xu Rao (1):
      vhost/net: Fix receive queue test in busy poll

Yuho Choi (1):
      nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails

chenglong ma (2):
      vduse: reject imports backed by VDUSE domain files
      vduse: don't set VM_IO on the domain file mapping

xiongweimin (1):
      vhost-vdpa: reject zero-size unmap

 drivers/nvdimm/virtio_pmem.c         |   1 +
 drivers/vdpa/mlx5/core/mlx5_vdpa.h   |   2 +-
 drivers/vdpa/mlx5/core/mr.c          |  23 ++++++-
 drivers/vdpa/mlx5/net/mlx5_vnet.c    |  18 +++--
 drivers/vdpa/vdpa_user/iova_domain.c |   4 +-
 drivers/vhost/net.c                  |   2 +-
 drivers/vhost/vdpa.c                 |   5 +-
 drivers/virtio/virtio_balloon.c      |  59 ++++++++++++----
 drivers/virtio/virtio_ring.c         | 127 +++++++++++++++++++++++++++++++++++
 include/linux/virtio.h               |   2 +
 include/uapi/linux/vduse.h           |   6 +-
 11 files changed, 222 insertions(+), 27 deletions(-)

