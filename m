Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217498;
	b=AConXw8cy0P0W0S0MmqmV5sqW1f9MFPIrS1r3RLlWvnMevZjRXN0bGvfdimOQEBKFbWV
	 YKEUay4HCm70LscAKedaqvuJZGHn4tZ1/JJUR+ntDN9zg18M0hXc4GoAx8bHDkpXScu9S
	 7rpMKKSUDIO92YPXIgLjDX5eFOaq8xbQjyj4mVXSCN7a4+fX0U6iyKbaGYyOvRz+5vzgk
	 snhjyjlTlPYNe1bROsZJCAZwCJejqUUFcMdCcxglfwcydE3qUd3Rbm/h/IDi5sYk/yMv+
	 UOEHfjopM67FHV/5cPO+ycdeKpcOcDovBN2R1m6MCHUjYs+3tFmeEoC9xaoe/kFjd2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
	b=yn21rgo8DZTxUr0VT8ZJj3kJVj4Ss/IPOqGtuHSrEEYvVaAZsEJrsFu+b80KEsqS5uiE
	 qqi1cS0aZeVK5OgLhqAjaUC91f/dcFAhiCFJpvqUaVvLOp2NU8Iv8bOCGjM0x53kVGQkj
	 43ff8KbK4lZxekKuAnBA7rcqb4lNmzoY+dMXQ9qhXDB/uPlZtotFzilVa5FuzC1CtxFZ4
	 Xsf1SYxRfiHjD3u4Jmr7uOxP4FS6KX63xEqNyPnSdofWFXbExeVAPByUPM4FvuJGXPeak
	 hRb5A4ZF35LKP605ZefcWYy+x3yNPEDThubas5y1KTVWGRp1sULmCGnUuN9fA7D8QSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RLsaDOU6;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F2060A262B
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 03:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F2060A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RLsaDOU6
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-574ae6cc614so2705383b6e.1
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 19:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217497; x=1797822297; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=RLsaDOU6hiJ10H+mqOh58huX06Xl/RVgRv1fWpqhGgWz0RlQXoX26vFNjSj9y4rc7/
         yREQ6UAeKNdmp0Uw3aEYY5ov00wgrJWQxsvg0v6vmqYGAAN8J7PMSr2/oMdGm1FaMzQw
         z2zeMGbpaVy1B3HK3EIy9jJoPjRASTvTcjuvyI0it+zSMWzBa8XS8FiJhXQoNBarmiKM
         njr/HMBxgfAXYIL/2wn+qlSodQeMQTJs4gjddClTbYiAZSkfPfo1OtDrjTfcw4yZ7Sqo
         1iAQUoDttIVtEVrWRi+5RDoD66iyQ3eEJ4GlR6c35s+mTwpoR3IcGzuZKO9ZMJSKv8Jf
         QwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217497; x=1797822297;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=Lj0vAZwTGxyzvPmrRCOovP0ToMRFaI2qQDDNpTHqhjqJqOuseIQMCIWMYzbA56WVlS
         4iQkA3X7xGiR2f36eyEB+Xve4+XNbUva5OgEbOxHU5RK+/wYc5Oqj7Gt0xIXMON/L9Lb
         D+j8CIb2FL9U7yYim6+zUKwbAeVO/PsYDDINg/WkjynXhTez+bWeF4g/t5ChujseKX3Z
         0Quc72Bj4CEilrAWZ8gSVXfqiLX28a18ETlnaXyyxsZqunotdCFFNvcmYOi7Bl1+Ypf9
         ImRnJJ92wlHMsPQQukG/jYLWM1Nu9C0DnqgUdytH8V0dybyHyzFiNsTIxxXMfFt0AMoL
         TCWA==
X-Forwarded-Encrypted: i=1; AL+hErHDFI40+CNlt8Zwzr51LOaXzJouvb2SGXjtSifTF0chY9QZiyS2eCUXtXfaQwSLknEILTT9BGXSyJFw3BGBRw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8eGJ0d/2yeZKsoh+jwxnxuNH5C6QrmqM6g5M5nWkd1H5Fw/HNn
	TPdwT0p+WIxfSfuny3Bw2B5m1yBvwo1tdllsvPWFFO0714Ti2Q9/+xdQVFQKla4kILS5xJ5RVZ2
	JLFiGogxyBk0sCnrR8rYIoo1gJg==
X-Received: from iohf2-n1.prod.google.com ([2002:a05:6602:a5c2:10b0:9ea:d3e5:958d])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dcd:b0:71a:eb80:7546 with SMTP id 006d021491bc7-71c5b4a38c7mr5284173eaf.35.1797217496566;
 Sun, 13 Dec 2026 19:04:56 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:46 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-6-souravpanda@google.com>
Subject: [PATCH 5/7] vfs: allow fallocate() on character devices
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let character
devices through as well, so that a driver can implement ->fallocate().

No character device in the tree implements ->fallocate() today.  For
those the only change is the error.  Instead of -ENODEV they now get
what the checks further down return, which for an otherwise valid
request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
file on a filesystem without ->fallocate().

The first user is device-dax, in a later patch, where punching a hole
releases device memory.  An ioctl could do that too, but
madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
through ->fallocate() lets an allocator release part of a device-dax
mapping with the madvise() call it already uses for shmem.

The permission and sanity checks in vfs_fallocate() are unchanged and
still run before the driver is called.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 fs/open.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..95ae2d2c1f075 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !S_ISCHR(inode->i_mode))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

