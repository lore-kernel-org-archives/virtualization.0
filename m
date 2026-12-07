Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679218;
	b=HW0c+141o7v+4ktOI9dgcZuQ4i0hXaudKFfXUJomTVPw7chbOYxh/pRKh3jsvhvgDAf+
	 r6g53rQsgwTckt4bI0TcK7E0l2wpxfgeiOWFjirmqpexPHQgX94eBmeKYP2dtci/Bp69O
	 TZcJ87MOkKHchH3n3OSwlJWFYnsskXYbrFJFEJFJcWTcHNeCbGQskk9hzt0q6fw7FyeEG
	 csTUb5OVecazMvAxievFgkwK8aAFMl4wWqetzK1NbIvii9jcJJyWqvrQpTw8q31dnUx+O
	 33KDdDJxW34w12pWi298kHuPGFDSZtPQu3r83Df5BF9mqIi6K2w4zmUd32cUdTsRpRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=PRSqERaGlOXHtwOkdRCoh2cYP/CSSTcLilhWuyrqJoE=;
	b=5WfA8c75k9To6IoXHE3doLLtmlZaUrS8HGS0bILuvjmpT2tCiKiXJekC330a5mSuwnJi
	 //lmgUNLx15jyKOXebP/QueWwhNRuocZJbZqjMP3FJxjVZqJPGkFO1QNtqbRKOjLlBKcl
	 zLFgWdmY8fW9hNQ6zDlmY/NP+zI01jUXca3kJM4QQ0hVphdUdwlJzNYgWioqPRMaWNWHY
	 5X1glghoyNCkkeaVVHOkBW1RRg5em2e4hffP5Z3O3BjNsMBZKdrMpLaGLG39IWtl2aow0
	 uAVaWkOUVl7NxxRJa53G5nhG2Mi8JggCBtNgPouxPGeePV0jbusQ5lg7RKtOjAAp7lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AyrHDXdr;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057CF606A31C
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 21:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 057CF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AyrHDXdr
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-170135e43c7so400890c88.0
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 13:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679217; x=1797284017; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PRSqERaGlOXHtwOkdRCoh2cYP/CSSTcLilhWuyrqJoE=;
        b=AyrHDXdrUu4gkLiLb+jYhmAFXQyW6mw/Nx6IQRr8rZik9tTsVtzbIyPOLrzAK+VuYS
         7RCWyPKwDTMtBK8XmpNyV8iBTBCXW0LOM+ieLpp+foYsXbNo3POt/YrSZk8yd4R3zDLW
         PK5Kf5ZXqfaE5hNUkdu0U8QAlo9HXIKcBWnYl+7BCE8Zb1tvekwgyYsXjKpDDPBZfAcQ
         n+3EtNJeMNJkqT3JnRiA8XGaCASt/yOhOm9b/3Qfk2GgdLdfz1ejZZqdqkAsQCkjLZhm
         eeFwalpLW45Cg82XCuE4xICusGwoXPPb4pcRKzMIWk3N8HT+bW0H6+hMcfuXaXEpvwvA
         8PCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679217; x=1797284017;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PRSqERaGlOXHtwOkdRCoh2cYP/CSSTcLilhWuyrqJoE=;
        b=mTa4CsXi0X8wfKfbXmwiBzZj676rXQJ9NVRyBGL6IQuoXgLhSXbtrd8bazAbOikHz7
         PqrHAFq5iPXHpF/K3x17sINdDzA74D/SM78oJHwDtMRoOzqC5umdW4g805NrdKGbivHf
         KL6HuK/LKkfvMe0m9mdnOD/F712LnacHsvf4NXlJ3tkHHurTZBpylJRfQrRMtQ6/wa6i
         3He+H7clr+lY37bx0eWtzfSjqSqsjzr1YHIzOAamVQrlZQ1rdLJbEGbN2gTVeqV8XslS
         /U2kXhhLWDw/Qjvc3WI59yjBhm190MmlQOSotBreMAUNYaTcj1U9m5sAWE1Mm+6zFrVB
         8w3A==
X-Forwarded-Encrypted: i=1; AL+hErGd5YS4Mv79epOmd7bMyvqLoGZY/1raAZVcw31O9R0n+kdKuYeLvZKix+Xzw6bJA61JklTz0Jbj0zV30hxsCQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8jyLCK5rbagEoUD91420vWT5SCcdQGrW36kDK22/a78s7StYPs
	l+qSwHterKPmcRwR9KK/bB7C3YVImZlV2elZN9GRs3OkLcZ5U/QXSMIWGPjinZJPlpc=
X-Gm-Gg: AZFdTZfJdjMj1KxV/H1jp14oxBSawBe+xkp0a5yzJFHo8fgxm/VIhLrokGAs0Nl/aF7
	ENkvH3JRmIkckedho1A0qsSliuCPvAGT8uMPIIuJ2u5Mpn7TyRR6moRM9LSyDo9PrTkjYm7EJHZ
	mI1tu/BLndASAQYJ4MVbe1agGGjQTjgkXdTzyUpt0WUH52fw84Fx5ik6Mnh5eKHPTvozk4uSJsp
	h1sfuHUXuj0wVSvVTfeQE3KwswJHWjMYagtNfyKE8bnd/rUdVtq61LKhF3tFTz9Axzw9cA5MsLl
	1bWDoP5qaLkkPEOlsgbH4xZ+O8vUu0CuqD7cO1fscSwf9dCGwrrusRYBMPqHtWpvyLQJWd3Ure/
	znow5qXVb9zYwM0/dDKqJeE8tcE4Z3OOvmOQa/N1FdxPES1k8gfCYjREQx5Pgj4xT0LaEmRNTVX
	wQLpV+uVA3An4KYK+kI64/j+OWAn2KIJzv9fuwYSqG+nLO1loDyEYMNRWNf4gEg0OMM0XGJfXJZ
	dnBJLp+yD/OcwdvTnvOm6Tbky+LpY38/R7OjrNbESlVBqGFdh8CmLWuLYwY/1vVvmCd6wnbUC1p
	+kHEF71iA2k8NpGjlcKdqmsGDaXU//PTgl27Ie5BrGKxlmUstsUCC423REPvro+mrFwhd8wGV8B
	ld82o9JYDz0KbK8q8H9d4p0QRoY3yl4NqVaLnMAjVaX8egh5j
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b5d6fd1b65mr12270194c88.0.1796679217059;
        Mon, 07 Dec 2026 13:33:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/3] vhost, vduse: honor IOCB_NOWAIT on reads
Date: Mon, 07 Dec 2026 14:33:35 -0700
Message-Id: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWhERVXEYuqoWPRSqd+EnF3x
 fJbvHcBYyBkaLMLAu7E5F1CmWdgrHYzChqTQRayLmWhhPOHpih26zmKytQKG62xqSSkZA040fn
 tuv43b8OCJr4PuO8H4OtIC3AAAAA=
X-Change-ID: 20261207-nowait-vhost-4c67e8aae842
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

vhost-net and vhost-vsock IOTLB message reads and vduse request reads
only look at O_NONBLOCK when deciding whether to wait. Treat
IOCB_NOWAIT the same way and set FMODE_NOWAIT on the device files, so
RWF_NOWAIT works and io_uring can attempt these reads inline rather
than handing each one to io-wq.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Jens Axboe (3):
      vhost-net: honor IOCB_NOWAIT for IOTLB message reads
      vhost/vsock: honor IOCB_NOWAIT for IOTLB message reads
      vduse: honor IOCB_NOWAIT when reading requests

 drivers/vdpa/vdpa_user/vduse_dev.c | 4 +++-
 drivers/vhost/net.c                | 4 +++-
 drivers/vhost/vsock.c              | 4 +++-
 3 files changed, 9 insertions(+), 3 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-vhost-4c67e8aae842

Best regards,
--  
Jens Axboe

