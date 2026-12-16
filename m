Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441978;
	b=X+FRejQy+Orevy7h7vrfhg+PeuV5qx850P0NEgfVyfijfM/ydNz2WmzSJNzjRFxhgOp1
	 5mYYw1bbL+PxnUQXrmNq0p+KT641KgZ3E36zMxbOLlzOwSg91tahWg/4No+0mtASiClHE
	 32hGiqHI9T5F8LQjm8DZP7RMwIqXn801YOgg6pXXn3gaaQTmcG0Rg3xgpS/yHeu2aH6qR
	 oAT5yRzdf9fNNbx4yZxurwYulhYmcotrALeSFBLGlq3R75P/EG8G3nDmNhfytVQNPjNkr
	 R/3ir8/j48RtKDVytmAyBYDqgLbO/W6PatlP5HskjxkmzHRSVcW8+FY7fCd9J6J3zvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wbL8SdiW6WyBHINLb0wXte9iHkG99Wfuuq/UmgaDM7E=;
	b=mddraHw5Z6YmIWbwSF9btTU4j0Ke8XzXQPLl+eClNhJ2M4Bq5MDBZLMUDU1a4b/odZod
	 E9GcRE91m5RxLwGyKJPtFOCpufWriAzseswk9fat1/OyqzZHJyUCZpHxKKZ7h2HQr6dS6
	 Sg5xfpJsg2S824zeohxKY4kyr5SUvoPZTC90/dliMzHWZgTgv6inevXHITjz9p00hY/jm
	 zaDtV1rYYI8cYwSH0pXKtEXIWVY9wIyUAq4sLmttudnAGsTZmwAkhW7e49Ok9Fc3iQOBI
	 LJkLh+XSyh+97qdlcGVt4DGDy9EqWLXNUDOxuPJ2XRuKMbd3Ic7H68LcizEJAEULWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HD5hKtRC;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0978B606A339
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 17:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0978B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HD5hKtRC
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdslN-006iWQ-UR; Wed, 16 Dec 2026 18:26:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=wbL8SdiW6WyBHINLb0wXte9iHkG99Wfuuq/UmgaDM7E=; b=HD5hKtRCTLXUnVAt4V1+UZhSdK
	0i7zEbJT9PpekSosLDPtwSfKwOpCbvAM2VL+iNmNY4+GtSoBaDivkhxjACAnUDFuwNW6UTs7+MRtX
	s2szLbWlrSYDNXYgA/ro83dBJEM69FrwnCwLTZi/S0MJZo4DDskwwtT/lsnAISC9HWMWp+EXdHZzw
	iNmkOVXv+LRygsKGRytzOmn+6p5XZqk8AVGiDcUIUlEVN/VpAsRX2pfoLTW6JuCIOABY0nFBUDCU1
	iZnrJ/pZKLodI8J8y0Zsk4e9G4FsdzTUgEUAUsiAvVnSCHkr/fVIKH2p2vPjie9Cyal/flpofMib8
	TzC3ggpA==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdslI-0005nC-02; Wed, 16 Dec 2026 18:25:56 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdsl7-009rNu-0h;
	Wed, 16 Dec 2026 18:25:45 +0100
Message-ID: <b8c2ea4c-fe62-46e8-9f4b-c7a5e42dcd05@rbox.co>
Date: Wed, 16 Dec 2026 18:25:43 +0100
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
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
 <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>
 <ayFn7OQ7GudPFapx@sgarzare-redhat>
Content-Language: pl-PL, en-GB
In-Reply-To: <ayFn7OQ7GudPFapx@sgarzare-redhat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 17:22, Stefano Garzarella wrote:
> On Tue, Dec 15, 2026 at 04:59:40PM +0100, Michal Luczaj wrote:
>> On 12/15/26 03:47, Bobby Eshleman wrote:
>>> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>>> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
>>> vhost_vsock_reset_orphans(), which still sets sk_state to
>>> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
>>>
>>> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
>>> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>>
>> Right :)
>> https://lore.kernel.org/netdev/20261112-transport-reset-state-fix-v1-1-5698375f52a9@rbox.co/
> 
> I saw this patch briefly this morning and told myself I'd take a closer 
> look at the ML because I thought we'd already fixed it, and in fact...
> Thanks for the link :-)
> 
> Why haven't we merged it? To send it to net-next?
> ...

Yup. Sashiko was complaining about (un)related stuff, which I considered
net-next material as well. Plus I remember netdev Maintainers trying to
reduce the weight of pull requests.

That said, I really have no issue with landing it the way of this patch.

thanks,
Michal
