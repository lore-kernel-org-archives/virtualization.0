Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363627;
	b=2g/liZiSe0FXJz9yOli+xJRF2Zt1McqlkmtLmDd+nZZlY5VVCM+nBVSnPwQ3VDysi+xa
	 eU28HgIXVK6d7heg2QRY0om32qajPy+Z7j2D26OYO9w/kmSHrxDDzUlOM1xku4smsjg4v
	 2Tm2OoRC3PXFpz38UbuxHzDJq8jsiYEBxoUpXmX6cSW5unENYz5SIfBXSa1xgw/S9jjHn
	 HdUxHgAfv8qlibpwMzStw45IolUfmgmlTDO4mLrpbHjAQp8v/hRQIpmDrJvglVGA1ZxEf
	 AaDyRRWhGgrhECiouFDyCC9MNBoLQMo1wbZtx2SIEX+FfUpGD3oUZtzdhtL6vvgB7qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z0tfFtT9YtXtP5KzGNgm4mShSbbBA4I+utUeqSk0xbw=;
	b=zGdvAW3pVQpT+I6JZnJbFSuKlbuNv3FwGgpgl5bMJmfrbk7EcoUP3GgtR/cAzUxXOIrl
	 6bMiPUh3xwPESkqSSS5BzGqeVvJXAxCa4c0nq4UnfQjliCvOhHLvp6EgfKeEwuS1jnjIc
	 yd9wMomkoiFNdyhwjgeMnhti0c8HG20IUKTs1uF6s3j7peNqPSsBlF9XL6MbFPy4hKS64
	 1BMpYlMLMTOfTU6u6puN0+kXtkeQUIay2tjfWwtKjQoXC6qOw3pY9wIPM//S1a/9ID5x9
	 cyrH0w71MXQOuptEOm7qmnRyrM7GQp98Xw2dMnff36Bp0vSbcFMZtGcfEw7RQkmMxMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=eNruX+Hk;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF0B606A321
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 19:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF0B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=eNruX+Hk
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so585395a91.1
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 11:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797363626; x=1797968426; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z0tfFtT9YtXtP5KzGNgm4mShSbbBA4I+utUeqSk0xbw=;
        b=eNruX+HkUFKRhDTBcLK4S+bkXlLyzcWrX9R9Mhng+lVTbDJMQ5P4rbI/iYSFjDK3Ok
         1tEex38omMxgf6jiYwHZ8NslXaw7XvgVCWzjHcOC6zDVITIp9iz4ppaB+njliQtK0vCo
         PT0B2901B7YnGoAtlNfv3Fi/tbskj8ajFqqwtVfzRN9tavIroQ/1yV79eOBFbc2RJUAh
         Z6pKQgiuNwfUMElxxydd7aYElnN6HnCVXNseOyRdB7ebJxMZxZRF/9JRXDv+ATX9m0V/
         eorZRJnGWJOyJqAIcjF+x1r4oK+X3KddidTfETCv+oVXA6MvOphW7o3EfgeTdMwCFTkI
         3c1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363626; x=1797968426;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0tfFtT9YtXtP5KzGNgm4mShSbbBA4I+utUeqSk0xbw=;
        b=TAySVUARR6WmukBN/vOL5uOM5PHJUuVZOT/5PFBGDBOVDUbXniP+xZSL2l1/w+QTKx
         l8qT6jH4DZJl4hZ8gLg/+ShXPzkC/WGRwml+WnXfi/4m4InGdIldMejEcGR9bve+FIBd
         C7SiiNCEVQ0mQDlPThz4jNdjeFusC940Tzre7vqXw7X0w5rIMQHOscgnOwmF5/7U1HSW
         XvRA43xRPgK5d6UCmAhZgpC6Gx+daQ8GpPNZ70zXBqd7sUDOcnkHuGSxBak0uMAD4NBG
         kU7og8Bnb6IdJTt/xZ7FAqOa0ZVgwu9YZGR+uyNOAqmvQ1i4Af/JQahTekr6c7cVco9Y
         Sqnw==
X-Forwarded-Encrypted: i=1; AL+hErH84zOP01JjmlRTrc1MZVIj1TzutJLt4vFac+ZgMf9pDzS9Ra7OLNLVCEkToTAj424ywba7ycwjyzobSqX1iQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFEw5PgSotaSwm50OyfJJaRRaV4VgV99ypTLqEBIxISKMmshO7J
	nvUzgVhQNZoLXOe2tpZo8Modbo+fsqQBocpRpYWq/auXELwV30JOvx0tu5+OA4TzCP/6
X-Gm-Gg: AZFdTZdnKT2yTGcgyYuOXDdqKuNatvBCf7E1TscNm9dwc4wB5NYH3kiXa2qTlX9FB+F
	peoO1vMRZfaZbxjv2aI1RwGeRaTVwwGqyl8vuUD9a8l/WWvsIyTAUMF/IO18aclA15t8WObpc//
	rj3uGhYz7xWrjmSkaMIetVgZahxvOpDeU+7qD428TN+coKB7nlNPPFiLemCZyjpdxVV7wUhr8Ls
	EZVuhJ+8nAKZ7ORvLSg29YmLaKa8EwG9Gj9pKil8HDB0r3MAELzGeoSNud6wE1IddRvZ2UnfNxV
	CxHi54K/79yqz0BXYL7tzfgxhxqutdXOWGAmj5GXY8TMXOZGZ9VrEP6Fsbv+Amt0/yupAA6j8EL
	MMJIG+RGdqD5ZPjMyCZqHF7YX1Lgbd7j21ttjY200PkxngMBP52mM0noUrg6XxUWlqt//nnKZ/0
	xbk+fl2PoALCZKlcNzbs96OX7yScewWbVi74nsfYAXhyxpybBcIgoHwWd3ddEWW4sdqzodn6vee
	+sf8TimGSA68UetJAn3qCpYNQjEYuHx7r0N4LUIdAv+Pclmge77DBT5qcVamjtFASXcpc8NfjkV
	s6I1EaOvK4HjF2388zYqy+oXq1bZN3Q3obppyBd967Ihzu3OF6OJnuzdRG8QdfTAyh0h1gANRoX
	R0kx+ZWfBpAk2gCLq9+ZosCkHaRKVE65+SFLnkWj1OvMB4f1SVAndDQXABCE1Nf6tcDdLuc5zhd
	798y5muhcSgVE=
X-Received: by 2002:a17:90b:2542:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b945f1ac41mr503393a91.41.1797363626166;
        Tue, 15 Dec 2026 11:40:26 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm5744014a91.9.2026.12.15.11.40.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:40:25 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Subject: Re: [PATCH net 2/2] vsock/test: add test for SOCK_STREAM queues over INT_MAX
Date: Wed, 16 Dec 2026 04:39:48 +0900
Message-ID: <179736358890.694131.18116534031226532973@ikotaslabs.com>
In-Reply-To: <179711415839.3136.9591195710436320360@kernel.org>
References: <5de243819ed0eae06d089401198c894ed9d9ae73.1796693971.git.ryosuke@ikotaslabs.com> <179711415839.3136.9591195710436320360@kernel.org>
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

Thanks for the review. I checked each point in a 6 GiB x86-64 KVM
guest. Results are inline, along with what I plan for v2.

> Will this recv() succeed on a kernel that only has the SIOCINQ clamp?

No. With only the SIOCINQ fix, MSG_PEEK returned -2147483647. With only
the STREAM fix, SIOCINQ reported -2147483647. With both, the test
passed. The test as posted also failed at MSG_PEEK with only the
SIOCINQ fix and passed with both.

> Could this patch be ordered after the receive readiness fix in the same
> series, and could the commit message name that fix?

Yes. The fix is "vsock: avoid narrowing the receive queue length to
int", posted separately and not yet in net. My current plan for v2 is
one series: that fix as 1/3, the SIOCINQ clamp as 2/3, and this test
as 3/3 with a commit message that names both fixes.

> Should this test look at opts->peer_cid before running?

Yes. I ran both processes in the same guest with --peer-cid 3. The test
as posted reported a pass from its local run, without having to connect
to any external peer.

> Should test_stream_large_queue() skip unless opts->peer_cid is
> VMADDR_CID_LOCAL? Or would you rather queue the data over the
> transport selected by --peer-cid, with the memory checks done on the
> receiving side?

Skip. In my local rework the client sends SKIP when peer_cid is not
VMADDR_CID_LOCAL, and with the same --peer-cid 3 setup both sides
skipped. This was a single-guest check, not a guest-to-guest run. I
plan to carry the skip into v2.

> Is the control_readln() window long enough for one batch?

Not when a batch is slow. As a diagnostic I added a 25 ms delay after
each send_buf() in the first 32 MiB batch only. In the same guest, the
test as posted then hit the server's 10 second limit and failed with
"recv timed out".

In my local rework the sender checks the monotonic clock as it sends
and reports progress about every 3 seconds. With the same delay it
passed, and the normal timeout is unchanged. I plan to carry this into
v2.

Thanks,
Ryosuke

pw-bot: cr
