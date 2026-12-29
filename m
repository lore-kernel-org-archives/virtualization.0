Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563659;
	b=bYKqhg7Hjk4/ky6xCvx0/FsigtM//G6jmxPOagZtWc32Z32M44MifeKjMWS8OngVvhnD
	 KXcXUCdeoGlmWSRdE4vDarqJ8HB9A3H0hf9fENxqvwZL3LADXiZqA8t/Nxu1UBGThp6nt
	 yNgsOc8f2ozzd3nJygQ6CV14GoVIMmISWKX5hBN+sFdgkq34inQYciszPKY0BYBe3SfAn
	 KiuiwQv1eGvz7pNeTsfw3V3rmDBx0gXJFf3JHE7mKxZ6TnD3fMBYdPK6aUx31i5zzxH7p
	 oim4TSGS8xYq2Ke2jv0jZdCbQ9Phc6GYlpuy7nTzoyWeRwd8VC4ts5SKe49FZtZQZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nMgLUlopu5QiZvMWZ4dRk9Y0Q4x6Ozz/DXo/Sh6RsTQ=;
	b=vBad6mk+ZVJdwcCxhVRyE0yfNrkM66WpQflqFWISJzDJa9VY8DDM3bD9HThdTb9vlBXW
	 bbu08wYIhchSglJpw3V8TnOemqW+g/SPChJBOIMi3pwEd8UoS/nXU4Ci3bUXo40S+FdyF
	 SppBl+yxbMHxdmz9d1f0ikBm9OXKOzEIMcI2a38tVy6kqOdrglAm5NEiefHgtYzX15Pcy
	 EIriI427KtZLBC/WEcbK358QjVqDYEnPGkQNr6u9yMp8U7Qi4Q0eyF7L4TqSVQEQ5K6RI
	 joBw8P9Z9QOlMJTOx/bb874HorwnufFqw89BCNR/8yMi+nmjDmo6rbdXrvnY9URJIcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzFPDd99;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EFF606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83EFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzFPDd99
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so2592724a12.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563659; x=1799168459; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMgLUlopu5QiZvMWZ4dRk9Y0Q4x6Ozz/DXo/Sh6RsTQ=;
        b=VzFPDd99R8iKXCfMlNNhgODPj4WRa6YAgUAFrxi05aNmBlIKpTtINnkjgk+C1BzUbF
         /BcFwSnPPN/TjTxRiHh5jz1mVAdEROtAwRVCBPRVSlAvjAo87H3otGiMUL+SVtFjzsmn
         bOi05lxRPhO5ocbDlGSOVy5LZ9SLYnPLYRN231/eBZTLBg8/k1aLII3WpYlw0nONz1FH
         c6dF4Dg3MgTspx1rwCWqZ1CK68OrkxsFPGym4ytPAryBgalp9pjXWfHHVzLMOie+fOEQ
         jv5hOzgJIMwHrLMit//ObLv+GGMX8wSM74T3FOlmuXIoaHcTLz/32uqUbXJC2zlhxDb0
         RWQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563659; x=1799168459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMgLUlopu5QiZvMWZ4dRk9Y0Q4x6Ozz/DXo/Sh6RsTQ=;
        b=xyBDAtL8l+WiMg0s1qyCRSwaUu9J8GBgEjionq/FNyvbEIsfySQnsU17FRWiO4hItO
         8PS33I2MWa4itWRs6t2XCTghFCDGvShhpZm9aK1raRgWm9umJ3wd6E1Xu+lHlxtmRq9H
         /CN5z3i50j4KyGzz/9rqsqQ2io9l0uBpfvLynR1F6wKaSo4J8bSvn/7zTOxchac2HwuJ
         0QGWUhNkMzHbacMj/duzTHn38bu53U7VknGDQaKeQAvJGKwhC8b7XI2sFU+Q4PLqYVX4
         1Y+lQSEtZ1UtwUECBDniFzMr6XXQubZV/U1HCy5ASsD9dgHnriiQs/Ynewm2x2MDdDGR
         PGAA==
X-Forwarded-Encrypted: i=1; AL+hErFncOMBWJLhn/gRxcJdZgwxwBnufzgHXd++OPg/ELpqB9AKYucUc4xzb+KPGD49BcCxwkfdsWsO9G2tL1YTkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGpU4uqkzc/pFmcpOjanl+DcnPtFJfxa6Lzp1/0m+WxifGBzxQQ
	rnqQcJo0X+oXQ4hRqjVSbOrp/yqgTy222sKM0NjcpoAewS2pkC+iTi9R
X-Gm-Gg: AZFdTZdMwY4ILUwqjBhHLUiH7J5NsMB1yl1JvW4YwXmx+FhbWN9GEj0aNm9khXSzEcc
	BsCI+BdlrIWCozhl8LQyYlCvXScJ6L7JMSVCJWxZ7ZbIN6i7m02X3VyvO+Xf3l+sdOeed6Or61b
	peDgbTGciura8Enn1t9jT+9ZwANWKV4d/p4GMBQz6a0AmV2ZBkSLa8UYBzq+B/o+6J38cA5mHgG
	vMuVptAEkfpxn8DCMToLr6jfympw9L1Ib8fIsh1xbKEfAQ6Mh1pk6NG7h73vt9ZhGrTMgcjh09W
	PsPZcs1nV94H3YroB5JzNkmbme7/6Aj0wap+1IuMIrsIs1jny8ADE99gcoWPCCHLUi2mBPTyiXI
	SUxEb05PS86LzttqJTNNWzQ1txArGxcQ3W3ptntXzeZPRYdgPmaEptL8B0TVm77V+2gKig9RyAX
	CP8BWCYQy0dwTdHAkDAaI8o1lDqeLk8WNgSVTto9XEzSk0p4Y+sThcKZlf9bsVb8jhOnGv3W6fF
	SBdx59vdclfX+iD/1vX/9OZD6vRxhErQYXWhr+3C0Q0OzgIMyn+FbVXnUNXaoZ0ce0GD9i4EniY
	rF3l6IbtPKiowg7YVG3rt2CDvG4PsXR1o5pM9a037UN1gqOMJ8d/fEAi1sS6czJh/jdAP2O7KJU
	bpLA6VTk7Cjtl
X-Received: by 2002:a05:6a20:7344:b0:42f:eb44:8795 with SMTP id adf61e73a8af0-430dd03601emr21967590637.14.1798563658671;
        Tue, 29 Dec 2026 09:00:58 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:00:58 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v4 0/4] drm/virtio: fix failed resume and suspend races
Date: Tue, 29 Dec 2026 22:30:45 +0530
Message-ID: <20261229170049.3268035-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Patch 1 is the v3 patch, extended. A resume which fails leaves the driver
bound with pointers to freed virtqueues, which an unprivileged client of
the render node can then use. Patches 2 and 3 fix older problems on the same
path which the reviews of v3 pointed out. Patch 4 makes the ioctls fail on a
device which did not come back.

v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v3:

 - 1/4: a resume which failed now stays failed. v3 let a later suspend and
   resume bring the device back, although the guest and the host no longer
   agreed about which resources and contexts existed.
 - 1/4: end the waits of dropped commands. mmap() of a blob slept forever
   and blocked the next suspend. A UUID request would do the same.
 - 1/4: do not cache a capset which can never become valid, give the pages
   of a dropped transfer back to the CPU, keep the panic handler out of the
   missing virtqueues.
 - 2/4, 3/4, 4/4: new.

Not handled here:

 - KMS updates still report success on a device which failed to resume, as
   their commands are dropped.
 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The races closed by patch 2 were not reproduced, and the
UUID, panic, PRIME import and dropped transfer paths are checked by reading
the code only.
