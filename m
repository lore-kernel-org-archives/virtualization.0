Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841352;
	b=x1pwNcSSVFQEh4sSXsznwGRPzEdz6E8wlFLh+CyrUs6hk5AIAB0n1xkiy7aJVRAv8Bfl
	 Brc67lKwYcBLfTUUacXmrjVd0N85CDBnNYXVc6ovBlvTwu8sKzD8OsJHS0D2sV/mj1xlH
	 cDov/qUy4m8vvVezQpyPqdVdORISsw8AglJw3COHJ7PCgo/JNdRVzkPkEGxKnp4LK2pnz
	 6hvwYvMotBjQSU2alC3eTFxhga2lwPix8v+ZQTt4Gmu750yPjiPPDpYZgXe/41ZYGCePi
	 iOYpX4vOBudLIgHCewu1XxMJiSBoDznZJ2ODHSRWs3NdFtRaNlroxQftnmYx4LBWYQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=DPiFQfS/m5NYF8VLC7ghazRjX87ro0qFE7L3ZP6CxX4=;
	b=DqlfQzCd0wM9vB+B7rjUP8ctdlmIAjCek+7MKRU7a6q7Mdq4rWJ5ClFK5zqIR9ryKCgu
	 +E2FaXks8syrNlebm1YbKqJ3U5axAShVfJNUkbPMSrbD9UK1gSJluXZTCwzi1fTwYzMmj
	 8iLA2EoyxbmKyuletyym/rGwS1WEPuoc6XEmXaplTtS8tKCvcUO2WNzFVuEqX2llKGK6x
	 Bbx75RMQ6YmodZGWc0xVH5eG5pSmfjYeilxudIsn9cy+wmUtbsdcnfKDNWYeQmB131oOD
	 K0HPpQEmZBeYezJPzCCMQ6f7NaeFmvgotkgxE6+kw+NTWp5hB6hyZLX1S8kOa/Yrdow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=crYP6CPJ;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAE3606A31A
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 18:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=crYP6CPJ
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ad1db7e31so95443eaf.1
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 10:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841351; x=1797446151; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DPiFQfS/m5NYF8VLC7ghazRjX87ro0qFE7L3ZP6CxX4=;
        b=crYP6CPJg8n2sFwqJExeiAsbUa2sLjoIeCtTxVzg094vzQIof44l6Y7NFBmCY2OUND
         /AWxuUtaOHQcsSx9A7VAq81yUUihYkv5IPLPag+KDAIk+M8Tng/2UR7bL18epunmxyux
         oRGPns20ALv6wIBg4QvsLY8rkjubm4nxe3GOFwD1PROu+rGm+3eVLk8qocu4HdabqWai
         WX2/UdfZIwR6DWIOFdeHJXwM4IRKdUAewcatf5M4rJlh563P2jzeXnHo9EIafXjbto69
         huPPegmBf8woXhfKycH/BcKHGpN4WPZEDGNv54NUhdfAu1Zm8AX20aA9M2rlnxjeqZwr
         Yg9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841351; x=1797446151;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DPiFQfS/m5NYF8VLC7ghazRjX87ro0qFE7L3ZP6CxX4=;
        b=E/rBJ3H59jr+4G7XvaTQoawD2euuuVTbtrKsFZX/BaB6OyQKHYTpf9ICdQPw7Nu45E
         oS4hIqfk8r7WwH5dc7Z20OvgQEDcbJ0noPXrESp8ArlG1qQ7H/rSwcj8rHpZ9Bt6ul11
         Fm3JJ7fdU4yqFyH6XsVYP+iLeparnawDMo8TReY8DtWeutD8aAx7B/NBLL46AEymsrOU
         kZBN3gGOyeihNR4I+l0v5FNrYYob8YTOtpVl6en7R+UCPoX341zCzXRExOL4oPLjoZIH
         ZR0gJY2QzuklYdKQVe5Gd96zEOQMd5FwLxWGy7/bDkgciXczpusizhbEoVe3niStEdIE
         pazQ==
X-Forwarded-Encrypted: i=1; AL+hErE9JYj5p3vZpEn78RQShVVMNXZdW7hrsmWFuxY/+vDJ5B9ItFXDVzz/F8GzbHB+WkPX3eioC5eUMhviYyDxEA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+B7DExpEKZ1M1m0PQ64aBk/YT+wI+sGuKHgN9mLZq1FKSNhdg8
	vFAVYUO02COvKL83ESwSRQO5B1Qjs8Uhobhqv3mu4T3NSqOEBQWIKwSZZfXUaMafyQGcnnxJR20
	98D7FKVQ=
X-Gm-Gg: AZFdTZfXa8hATzLuw1nUl2C0J+kjE3bM1cA6gN+Ysljb0WvHpHpN0vreSYTdJCOQrRH
	Lu0Dngp9krUDU3GN3y6lHRbs0vacAeb5URvGYCJAADM8JFhWriNL1eJl+PAhDwiSnI+2lNbN0jH
	9do3EuJt3U/3NNVlo52kFesAsC3GVLoo2MSNmbMgzPmEugBjAaGKHWYluZ+YR2T5tWIDSYg8YtF
	rnYBy26rz33jwBeyVGuZwrHMdOxWIV+HImWR3//i+IL+q7pSls2N/t8Q0m9nQgchb0aGGWHuaiD
	58B8PifZ6Y3w8+bMgahAlSyC99JWE5rZan2K6s6MTfzkW2zvBrjKkcl1sDWo5aoST/y3K40eXjN
	WFBM1QNAvCIK1xXDKX7RieD5xQZIvFK5hfweEVujDHyZ28G6Qvp7jcAbwGOrRReK+5mk2OlcRZT
	wnMuNCxZVMrLaKl73Zny2aUevTy23QUS7+8D8bdjnZ84hAMWTfwQS98qYcO2u4FlhWUXwfVSynB
	FfvSkOU7KdrdqchN+AJo729K5ZidLV4bQB4eNpk1PCYsVqe6HTv8MCkgdzM3MX2sPSn4Jl829nu
	114QjvFg1+Z/vWud2j34TyofkeAS14+6BRg0dKGgqA31cEg+0B8G76oiZOI3v7ZfH7dkjEZZScb
	Shf4jV0RyHvZ4kQc83+uCRSMMeIGZQSu1wE2k2dRJYOQVz4u4jLkkGX4XS/4mbZUtXn/t
X-Received: by 2002:a05:6808:3190:b0:55b:f88d:6e8e with SMTP id 5614622812f47-57faac536cbmr295277b6e.11.1796841350788;
        Wed, 09 Dec 2026 10:35:50 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/5] vhost, vduse: honor IOCB_NOWAIT
Date: Wed, 09 Dec 2026 11:35:48 -0700
Message-Id: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU2ZkAKuvIdhUdtRRkxr2lo1h
 LtbcO3yJe+/P0OkwBThUM0QKHNk7wrgrgIzanclwbYwoERVo2yF8y/NSeTRxyQao1rqtKauQSi
 TR6ALv7fcafhxfJ5vZNLaWI2RY/Lhs/3levX+pHMtpEDsbdNrRaqVx4mCo/veTjAsy/IFnPG9U
 LoAAAA=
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

FMODE_NOWAIT covers writes as well. Patch 1 fixes poll never reporting
the vhost IOTLB file as writable, which on its own keeps an io_uring
write to it from ever completing. Patch 2 lets an IOTLB message write
be done without waiting for the device and vq locks, and patches 3 and
4 then honor IOCB_NOWAIT for both directions. A vduse write doesn't
wait for anything as it is.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- New patch 1: report EPOLLOUT for the vhost IOTLB file
- New patch 2: IOTLB message writes can be done with trylocks
- vhost-net, vhost-vsock: honor IOCB_NOWAIT for writes too, rather than
  have an IOCB_NOWAIT write wait for the device and vq locks (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk

---
Jens Axboe (5):
      vhost: report the IOTLB file as writable in poll
      vhost: let an IOTLB message write be done without waiting
      vhost-net: honor IOCB_NOWAIT for IOTLB messages
      vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
      vduse: honor IOCB_NOWAIT when reading requests

 drivers/vdpa/vdpa_user/vduse_dev.c |  4 +++-
 drivers/vhost/net.c                |  6 ++++--
 drivers/vhost/vdpa.c               |  2 +-
 drivers/vhost/vhost.c              | 42 +++++++++++++++++++++++++++++++-------
 drivers/vhost/vhost.h              |  2 +-
 drivers/vhost/vsock.c              |  6 ++++--
 6 files changed, 48 insertions(+), 14 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-vhost-4c67e8aae842

Best regards,
--  
Jens Axboe

