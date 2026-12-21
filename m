Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868311;
	b=d3DRZP1Yal9CSnvEMf8vv9+pDdpPpQHP+kT6azx6fH9F6Td5SqZESLB3qaxIntKJZnps
	 7gzUPVS9B4qTp1EYwFnktUJhd5ZxbWXy3k6aZ18AdcX6X/WHVZoqYAIegTwe4an84B5sN
	 qeys74FMt1bBfRYmUvWtZlbWk2yqgCz5uqFLjgs/ljT0Afr4J1LDzmKT5x06CbT9sMvrk
	 I9qCak9k7LsV0d/DnmWYo+8CoJd2msaP1b98n3AlEjLjBK20+lhbmUtQiFRo879hSDQJl
	 MIdthEG2svEp/aggddTa9AP72vffWTpRuh07DvcC40yT3bmKHI6drgSjwGLlYhCbBDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mhluDG+UdCJ2fllONaRNE4JS6iuVjBP9WXIorxpgnY0=;
	b=30Y0KRXY+yFNNnBGurO/S2T3ABbveYvo7CuRiUHsLPKz8iPMkatA0rqr93matwT/0ZCE
	 A/9bZ5GF6/3Jyop7zBSRnW8dbU/+NDAJBDUjZp/KEkAhehOwMnvpfVr/nT8u5TCLQWAQL
	 aqMAb1u55rsSOsq32MnzeWVg+o4pGFPvT3OFMVpHyWIoTesPXT4ocpFlbH+Vb6RCijFOe
	 RVWe26xiVMTX2kDwcY1lTs3uSEfqWDIMYRWud+LVGlUdr0Q0Ev0rMi/MvP1xum6gFdJ2x
	 +YoNXp3rMoUsZiVtlK6NVBHkHwiQpOl4liJrU+13Tt4PSl0FeAZ9HK0/om29E4rOkAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfhbkuEw;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A726606A334
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 15:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A726606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfhbkuEw
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86653b3fa1aso666560a34.2
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 07:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868310; x=1798473110; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mhluDG+UdCJ2fllONaRNE4JS6iuVjBP9WXIorxpgnY0=;
        b=cfhbkuEwLhN1NbvZ5tWKib7KW+PbgscgdincAe42w+tehxEXPyBDyFrjr1UC445sFN
         63N/GTpTyatDJXdDWpK+DmPXKD7/fF9jWSGFojCcyxcy6Pty7pOAXkEjF9Kc4RAj19Yc
         ryrdw2IwfmCKTXI66Pg28od/d4jO112Y0/zM/q5C0D2okP9NNrxSYhBqsb3YaU4xAljU
         OwOimNwrvbjLdj5ichEyirYfQL0A8ZgaCErcHpY8cwtkbXnYRou5Rx8G5+TIEt3wD06q
         i5IT6Am8YvxMduOYEkE9StbfXapFi7qTZppywID0mqivH5AwuLUWtx5hKNl1g+Y9lVWP
         ewbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868310; x=1798473110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mhluDG+UdCJ2fllONaRNE4JS6iuVjBP9WXIorxpgnY0=;
        b=oyJnRLiL8QfRQVeP3D4FwY2df07uuqczV2JIGlmzO5q9oTbU94FDrMckEXm+ptiCem
         gi+wUP1Nb7uv1iCArEJNykvI4SkDnQJNWsUr66UBtwIoDMBI1xzspjo95txvQ5n5hdw0
         IFxfR1nQhj1PCFuYh0cT4VPGzsGAsMvAxlrUxy0CUhf7eqOhjb6ZiYD3XWqkZqy6aWJ3
         HuymGDXKANS2VUGKPJ3yzrd604x/f0iEIs1vXDNEpEf7O6j6BunJY6wqSr+q3hOqxaWw
         SOk0ZNA5c6IpieifP6hJNsDaK94hqwO/vlwp2LSnK8uFxt+cRyP3usNusXfMlseHmNnm
         eX2A==
X-Forwarded-Encrypted: i=1; AL+hErEStJRDPJl61O/fhCCPmn6zbVt3fBoSfjxbfnGu+lMEXmBXb6n3K4Ar3fU0GyQCfg3mrekQzzEPb+VG9vrS3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHaKp4FIaYA5bHWwf3Qm0Gp2b2w6vvIyvNvP5va527PZy43FpUX
	gw0JO4uMUVz16yd2PFywYkUEyn/Q6aeywvBoKE+Xm2t9kpPHPNgBdqj3
X-Gm-Gg: AZFdTZdrahbmtd5dpEHWQQJG4kPtzl7QlftBolUSjMdZkFPOyRQV539AYY5wxeIMgVW
	7JC4xASvgKOE2rFBP0MrxJieLo2fEMdWE98MYTaawbpPz9gNT3J2viMXDUxOuDhXANJSGwmmNFx
	2L1aGn4K9CQk5aRzKhxiSMqvzgWRp8HXcdFiYIgLWDQqFvgEFtzU6aCI1K6ngCWIHvTQVfAicG3
	pm0iO1hueEMYZhHaRM3RaBbmaPUxxaGzlbQD8HIDcpXcxL9oogkPvtIvJsMT9i7lhjlxHOxJ0vr
	PNkRVUhsSITcsICdc7+w/bIqj3PADFW3dJQzTxtGAURw0icArW1h5Jazwg0OwSpmoJlyAHb+1Vi
	COSu7JEZbeIjnq/sSCvEGYMG8ZSHeM9waIpKOyW0ullZgwAx3RnhAuqyrSppvVgsrTU4q3DM5E+
	+x4YJ/p3hmYQxDY/9U7dwrtLWEG/VYtEl5Vr/w3qcprzTS2BdZYpf/kBm5h0ZoidUdIymSfQjfR
	tYGPOuU3M7Jbru1ygdUu1fBxYBwkojbeo3tDXodJI4nIX69RyJEWSVrvvJ5COy1JjKwT2RSNCK3
	z0r0TCf3Y/qh/S8qFZMxA3vFpAlP4L7M2Dx0ra6hppxLRUOvlaflcdA3HflaxAhLcwtIjIn5VHu
	Wqt6mNEm93/qxJ/8YTFW/Lt6YsscxXJcqRqDCkIBD6Dv0NM4iZXTXibp+W6zFktk3hIRnRT4uYM
	01uITIWoOARnCm
X-Received: by 2002:a05:6830:448e:b0:864:5160:dfac with SMTP id 46e09a7af769-8664e538f0bmr5784705a34.3.1797868309959;
        Mon, 21 Dec 2026 07:51:49 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm7129126a34.2.2026.12.21.07.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:51:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Gonglei <arei.gonglei@huawei.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	wangyangxin <wangyangxin1@huawei.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/2] crypto: virtio - Stop done_work before freeing the data queues
Date: Mon, 21 Dec 2026 15:48:41 +0000
Message-ID: <20261221155142.705582-4-oss.patchbox@gmail.com>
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

virtcrypto_remove() and virtcrypto_freeze() reset the device and then
free the data queues. A data queue interrupt that comes in before the
reset can leave done_work queued, and the work then runs on the freed
queues. remove() cancels the work too early to prevent this, and
freeze() does not stop it at all. Both patches use disable_work_sync().
The probe() and restore() error paths also delete the queues without
stopping the work; they are not covered by this series.

An LLM helped write this letter and the reproduction test, and ran
the test.

Tested on v7.4 (87b69755cfd3) with KASAN in a KVM guest with two vCPUs,
using test-only changes: QEMU completes a data queue buffer and raises
the interrupt when it gets a kick with nothing available (standing in
for a request that completes in that window), remove() and freeze() kick
dataq.0 right before the device reset, and done_work waits 3 s before it
touches the queue, standing in for a vCPU the host does not run.
remove() runs from a driver unbind, freeze() from hibernation with
pm_test=devices, each on the vCPU that does not take the data queue
interrupt. With the crypto engine thread kept on that vCPU, the
unpatched kernel reports a slab-use-after-free in virtcrypto_done_work()
3 of 3 times on each path (details in each patch). Without that,
stopping the engine thread can wait for the delayed work, and the report
shows up 2 of 3 (remove) and 2 of 5 (freeze) times. With the series, 6
of 6 runs on each path are clean. W=1 builds of the driver show no
warnings. No crypto request was sent after the thaw: restore() allocates
the data queues and initializes their works again, so the disabled works
do not carry over.

Yuho Choi (2):
  crypto: virtio - Disable the data queue done work on remove
  crypto: virtio - Disable the data queue done work on freeze

 drivers/crypto/virtio/virtio_crypto_core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

