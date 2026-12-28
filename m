Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467091;
	b=m8k8jmMv3sFlMFv/G/V5XEhPvVQXtJYCPmY3CoeTsZnHbvvkYgoKc9RXtB9dlyguvZZz
	 kD2YedP57iZ6cY9H6h4MNgdnJeuvP6DMyLdRbNwM1Wcfs82hVf/HcnozUUUTIpiy+Sow+
	 pb0FGAKSAYh2e/4XcXzAM3MYPQ81PSZ79fYjRlnZTiOibfUeXaWI0Zmjq7F9eXwCsZSRb
	 /N8Mcf1XbiFMN5qSyiPuLeLIdjfvv6zYsi/0Eic+Ay6G0RbVk9b6EEXnjDfWcul+mHRUz
	 2gjGW/zeldDGV0cH7ChOlVLxWOIrfFfZQSA0EWfMEYxAkzcm69MX7QD8HiziEi/nKRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=mRRkFvUAVRuiLgoEmLG57GmHvp6MwmlhSdgOIqqFTr4=;
	b=mhMazQ+u8FH/MsiZ2ykg/UtMjTdrjIWMdgmPTKgJYKfM13nOybP1hl/bA0w6LZZIGFHF
	 Zgrfc2wjxRFzUrZhgmA+D7mE/tPdUmBVtbiYZC+Qn1L6TEB9VVTssLh3+Y+FzzRky6H3a
	 C8CjpGs76YgAlQNcfaQ0YwNmuw81iURqKcMlafDxeqORMKswcvU6lXuy5dQFeV42x92jc
	 ZrpgFi7a8k/6OeOTJjDIHFp6qicIg4SkYVDJLAgxZxcwo63Es/VNafzyU2PB8ePodLMBz
	 lo98hkP8h8NhNbiv8moX4gSNkePCl6waJOd5JLwrNjEM46FF4n8KwGMO7/CN35iyqTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk0v8qGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B52606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 14:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk0v8qGM
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso3290779a91.2
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 06:11:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798467090; cv=none;
        d=google.com; s=arc-20260327;
        b=N/Hu1Fvz+l2VWSVNCquRbei71q9CPmGHPjfcDogIN83BKAIYF5/HxsAZKedlawBInU
         HvsvCs0MDlzFK0WmamK/umspgdftmvTF0ESAPwh1FikNx5bbLcSPb9tbhorbiH5c8VR3
         7zcvAhgAkmKvZhGDe0zAJzxJT7e2eGFz4TJ/16UJ34ab+d8uGwa9lb6UPHD3ERMZQP0/
         OH+/D08nsCvcZW+tBoaIEggIWYIcu/EA70qDyXF2vPJGN9M7bGvZPN6T15+jaFodyKeZ
         CbBH163JDKzFs1+t89WFWGHLY+2MgAQ/NICUf1ELNjh2X5BYoIu+LAzgRhUrmxnhS/6s
         q2bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mRRkFvUAVRuiLgoEmLG57GmHvp6MwmlhSdgOIqqFTr4=;
        fh=M9GupUmkQPrmVm5j1BrJi/ACaYKp5TbVoQrtTAsAFGE=;
        b=ln8fLRjc2fHxCfr0P4YvGALWIYiooYMXBTyj0hqRhRRl2gkr3ZkHE148fSNwqovDIF
         eGlXMRQFrJQycO/rXe0jLpHzxgM4Ou8928+b/nvonwL2UMfT9D6iW88ZNqkSOAArmzVb
         8DRwmas35JSMk8RFmIXVs0eWHm+eC0CrYw7cdaiMjU+pZH44wXBZoDU37vXurqvMNS32
         HGWaFKjfrCHZJBD1A+5QUr1eAkcFZBlLvwFwfDSeeAVJrnL/kpUq+m+iT1pNRg9+QjEt
         dYolMirRY3eUBm78mxoOm1JgWo21hHS/4/4xBqKDLhN/csME4A8Zs//FBrAlP7mQX2jJ
         2MaA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467090; x=1799071890; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mRRkFvUAVRuiLgoEmLG57GmHvp6MwmlhSdgOIqqFTr4=;
        b=dk0v8qGMgBB+dGeuHGiYRo1JeFzWdkEUOiBM7Jfq/9H3psNlZNkshnBOiIhwUmaSpF
         GEC+SGbl6hzgG5Ko1+b0bOHGg0MmkUDTMEmhIJPdVQWeze0qIP/x5oJAY61wjfceMOa/
         VF4Vrl0pebDn3r/qtm/dkt6HQnCIRcVQXbjcjB/ANDzmWz0Ju0Lu0JnpVSLr052V8ncy
         VnjC5xY6nsYVVQfr1VlIwJv2vKE433ROwT869nnLRiHmcBLX7Sm/o4v0ZaXBiEgfguI3
         +IRnb7aVT90Hx1NBDWm1zXPq8oDxI8Qbav1MtnQ4nIUvmhW66pdK0dPYlcS5etDEBNKD
         hOkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467090; x=1799071890;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mRRkFvUAVRuiLgoEmLG57GmHvp6MwmlhSdgOIqqFTr4=;
        b=QSDBIWsD4r0hAx4JnGFIOA4pMCCr1a7WKOphqsX5wi9Nj86mADr5cXcvWNoabz/pM0
         EmBFr6hiZRIr/oWWp6L05WfrV9Y0nvC0b/aayA8zWp0AH75CDTXndl3ecpWle4I5UxT4
         8v5A3tTKWWG+faxTIk92XehbKy5J6zKZbz4tR0cWpQs8oNdV7nPM1hs7ImoLFWEYgq6b
         kQ66BCMLQIR+HL1RhnIRZB87EgH5jIWKlXN4NlPbQjZTKZS9x8/zYCn6926D4+CvoFyI
         T/BLLqAJvtjKkJee4eAYvcXF7JSUk8KHre1wKkoo9tV3r6smEGweriqD/wJ93sItZbLP
         5UOA==
X-Gm-Message-State: AB4q+uFPoQzLk3t7kWPykXCODhFU3OQD0hJr27pyNapdyMU2Dfzfn0/K
	nDUTnq/YvChH+3hnFDSoxPIxeG9kZKuiPDt1+RG5TybgBgG/PHjYugYpaj2rwvYre5vIUmNV9he
	mLpSEeps5BtdBOaVH79b1C2ysl4+vQmA0nhFZbxAb9g==
X-Gm-Gg: AZFdTZdt2JskJAvcPD0tgYGjFqkAzaSbu7rhVOLMqNF+C7Uc2MsfqUetZQufzRe03vi
	FXfhmvEdzWdAGvVgYephz+vu+kzO3Wcdug+9mn4xETIcYbXmO//9MyTWDZ+/Rd9FvZ5fhFvcgbO
	CAHMQGkp/p/S3LbwoI0+7GTuc65761qcE3zpTNU4nzzYce3jjdBciRvLd4GivdtOFlAeSTHyu4h
	rnm5IlZvy58rowpPyFVzHLJzYH5CtjRUzqb5ggnCXb68wS/WtjCECDMzOkGKtZYLwtwpWC8fFmr
	GeJWyVGwi2ANuVgwMhFyzj72mL/rYiUJd+TODsuOQrElXeTc6fZbam0HicDpPMTZSlTS8oxjypi
	VEc8bGse1qspPa2a9BzsCjJRugztsZ6O8eT79WlqCz/XruLN0b64FZaEFhOU=
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id
 98e67ed59e1d1-3bbf927da8dmr12305446a91.3.1798467090478; Mon, 28 Dec 2026
 06:11:30 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0JLQu9Cw0LTQuNC80LjRgCDQkNCx0YPQsdCw0LrQuNGA0L7Qsg==?= <vladimirkrylov800@gmail.com>
Date: Mon, 28 Dec 2026 17:11:19 +0300
X-Gm-Features: Aa3M54rhxNnC-DBk-D7pv_r-SiJ9SHsyen8iRcrU6N2tUrcjJR00trShnyRvjDE
Message-ID: <CAFM6pFWS=bQnFj-FbzU-+RvKkg73n1tz4ns81D2pXJgfCSqggA@mail.gmail.com>
Subject: [RFC] drm/virtio: Suggest design for recovery from GPU backend restarts
To: virtualization@lists.linux.dev, dmitry.osipenko@collabora.com
Cc: dri-devel@lists.freedesktop.org, kraxel@redhat.com, airlied@redhat.com, 
	abubakirov.vladimir@h-partners.com, skorodumov.dmitry@huawei.com, 
	"matvejzenkov354@gmail.com" <matvejzenkov354@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

I am working on the following feature:

When a vhost-user-gpu backend crashes, the guest virtio-gpu driver is
left with in-flight commands, fences, and host-side resources that no
longer exist. This mechanism lets the guest survive without rebooting
or losing DRM file descriptors: if the application supports
`GL_ARB_robustness` it can recover its context and re-render; if not,
the application is aborted and the compositor is effectively
restarted.

We have a working prototype with KDE plasma and kwin_wayland. The
current implementation consists of approximately 1,300 insertions and
450 deletions.

Design
The mechanism is split across three layers: virtio-gpu driver, QEMU
vhost-user-gpu frontend and Mesa (virgl) + application. Currently only
OpenGL via virgl is supported.

QEMU frontend
QEMU detects socket disconnect/reconnect, reinitializes and validates
the backend, and raises the config interrupt with RESET_START or
RESET_FINISH.

Virtio-gpu driver
Reset is generation-based and driven by config interrupts: RESET_START
and RESET_FINISH.
At RESET_START  the driver bumps internal generation counter, fails
pending fences, and rejects stale work with -EIO error code.
At RESET_FINISH the driver resets the device and queues (with
SET_STATUS=0), revalidates capsets/display info. Also (for some
reasons, not explained here) reissues create commands for both
guest-backed and host-backed resources with stable IDs and reattached
contexts; host memory contents are lost.

UAPI changes:
1. New DRM_IOCTL_VIRTGPU_RESET_INFO ioctl that returns the current
driver-local generation counter and a reset-in-progress flag.
2. New DRM_IOCTL_VIRTGPU_WAIT_RESET_COMPLETE ioctl that waits for
reset completion.
3. New generation field in DRM_IOCTL_VIRTGPU_EXECBUFFER.

Userspace supplies the generation obtained from the new
DRM_IOCTL_VIRTGPU_RESET_INFO ioctl, and the driver rejects submissions
whose generation does not match the current driver-local generation
counter with -EIO.

Mesa and application
Mesa detects the reset through a failed submission (-EIO) or
reset-info, marks the virgl context lost, and reports the loss to the
application through GL_ARB_Robustness extension.
While reset is in progress Mesa rejects old-context work and the
application issues no rendering.
After reset completes the application destroys/recreates its context
and re-renders host-backed contents. Non-robust contexts wait for
reset completion and abort.

Best regards.
Vladimir Abubakirov
