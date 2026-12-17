Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543346;
	b=bfN71qi+09+Gkm6eGGfvZJxc+iJe0D1XlRaiF7oLdnhXzqfJfP6o8PTmlz1TAJiLDYJb
	 C9417qkUwjtr/uaAL0je5E8k7ZFxivI/gw+acxSvjrT5vPhsvihwK+OmsRYp2MpooEfh7
	 GHdz+ZIj6muJBpr/PBThabHt6wJ6TVQyGD4p9NVgcZvvK97hzvKymlEYbUWB1NsmOrwdT
	 zP/t5ie1IcwbCAnZ0SI0fi3etUXqoAA/7EhbbbyIdnHuNEIz6UTKLkGYyZsqbVrL7D7eR
	 JRQgcxWmBZrGfsgUuWHHhRPscXtA0LJKCNTz+Ln0p4GxFf49xcabj8aGK8Bar/Y/1cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1VmRwJgfldQdBNbN+mQh2dW9pyWZ4ygXBQ0kAzek49U=;
	b=p0Jr59bqTu2Wz44IxXPrgmB6VgWE4shApby7ACUOQSYCIvPiJJ7wSKm8QtxtW12cJtmX
	 P6VOQsjVit54nOCwvqScjh8qOhHZ/OHQhfs26Sz+CkmfW5JS6HBU9cLuJ2VdOlud/UIkw
	 fgeNZx94FpB229ARbZbBlCEV6IJwh5QZE0MQklrZIXtNTa1BIDdFJOzAa/ms8SusdS2nf
	 qKrEojpTwT2LPFM1bL9jKKpT+UCoI7YqKRKXGQ2IoafhWjr7SCCot81xB097xDwoNEyul
	 urf7+8SlPEUq4WdOgagfMoWLj+deLDcV/yTScRyUie5X022XaNHer3tfzeeGGrMFIQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=M1WNjIO3;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C94F606A33C;
	Thu, 17 Dec 2026 21:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C94F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=M1WNjIO3
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8X-00AbGw-6a; Thu, 17 Dec 2026 22:35:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=1VmRwJgfldQdBNbN+mQh2dW9pyWZ4ygXBQ0kAzek49U=; b=M1WNjIO3MDyDUbdUS3CX/5ctBs
	3l3NrGVZ05bIUGvaYI7zix6U4IZ0XIEdfaykGIryIyQFQ4tDIoVUFNjIRrFQCjSH1e9ZJKYNC/JFO
	Dpg7IHFAV+Xe0FkicelyKjfCmhzp8hw9D7SGIJjGHKqujGVyypnH1fcceo1s9Y4YcsKoGCVk/PmZg
	+5RDdCBWPB+HgFGYe/uUuu8GIr51N6YdNqA+l8RNt3m5f1LQKEN14d5bkMSdmqGX9/mcLV0J7kW4W
	bk1/tr9eDJQuH/QUXy985KlSQte62/d0VfV+Th+XEtFRu8tE2Ux+/8/v5AUi3DwtzaMmN2EssV68g
	xD+LvBdw==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8R-0006Ff-RW; Thu, 17 Dec 2026 22:35:35 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ8Q-00DD8I-B1;
	Thu, 17 Dec 2026 22:35:34 +0100
Message-ID: <7b5bf49f-198b-4153-a682-875102dc4b4b@rbox.co>
Date: Thu, 17 Dec 2026 22:35:33 +0100
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net 4/4] selftests/vsock: extend loopback tests with
 SEQPACKET
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mst@redhat.com, shuah@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
 <179743754024.3136.13160810089558328524@kernel.org>
Content-Language: pl-PL, en-GB
In-Reply-To: <179743754024.3136.13160810089558328524@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 17:12, netdev-bot+sashiko@kernel.org wrote:

> [Severity: Low]
> Should the commit message say that test_ns_same_local_loopback_ok() now
> depends on the earlier patch in this series, "vsock: allow SEQPACKET for
> local-mode same-ns loopback"?

I think it's ok.

> [Severity: Low]
> Is SOCK_STREAM=1 right on every architecture this script runs on?

Right, MIPS is an exception. Fixed in v2.

> [Severity: Medium]
> Can the SEQPACKET leg race with the teardown of the STREAM listener here?

True, it can. Teardown in v2 waits for exit.
