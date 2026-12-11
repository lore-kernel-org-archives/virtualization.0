Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019195;
	b=AEsqrYmPgiG2Cx0xfq3x3dKeY+JNJhypEEq2xFXlJCp36LGOn7CqALeri/82VllWEYR6
	 Nm2K0dKrGj124Mlga9Jbg1IuOcg0bupArQcOhDp3etQ2E7W4byT2t6ro69nvC/2Gk41+x
	 Q4H8Fb2fcHBxH9X494Wz2lIU5S32Qt+T/MzVHHW291JU80S7bLURzInUgkqVsvLPJ02O1
	 CDH56V6ZHFHQsGOvB8ATAhYAAzV8xqYvHI4ex8a5OUxsyXlqTDYXHvS5/2A2V5zbGDhJw
	 deTdOUTezb/4TIXEhpfEG/WioF0rb6UmfabLkVxQG6qGP7UQP400nVyxh+0f+G8df2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1GLPryarlh4t19F8y5QJkWfw//f4qzGmoPVvmLbOf2g=;
	b=Za5zPvlDuHTkPFQ6ro1iQ3PtXvhke4inkOSJjA4ZXfUtyS4+6GzbD0FPZ5Pg4z321mPX
	 mxxdlnpK+PK7hmeFIMUxz/frbpRQOkiH8iBv0cQ8LIxC3kVs+VokhyX5sHiP4OnhS2KCC
	 BkzZsLUW21uQB7XYhqf/zQlX0ZtJoOUj8iFY6sd1o7vBbxnh7lT23i9yj/u5lgJ9Bt+qb
	 bRLpZp6ejTH4oXebO1wtSduVubGC4uh/ZDvinUMkAjZaU4gco54ydKVwanipzueCArCZJ
	 Dex8oxhTdeGLK75vlNTqYcA22z7udbvp/rWYZnlTnywd4fZzp9gfMIHQjSjeGuxefNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="bFif7P/u";
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903D3606A31D;
	Fri, 11 Dec 2026 19:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=bFif7P/u
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xc6mL-009HY7-Gb; Fri, 11 Dec 2026 20:59:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=1GLPryarlh4t19F8y5QJkWfw//f4qzGmoPVvmLbOf2g=; b=bFif7P/uDlcp14iilSNMj6Fg9K
	MRwNHPexuQNSKyYGPZoxAKnVt92CGUHBdAkOL9TVCUsPVZOzM5Y5EKFkNd61z7bd5VijHm4n5i3h4
	mWtl9x2dTXDU7Tqm7QM8Y+AOvAlpYtrlgSKCmnjP2eyX+RNcCF83HHwZKmstEPSCE2h3hegSBPozC
	mEaYYN6ebFMRLH14CnttAapAoTdyyXxmx6BAU8pGOw59DydpCbXmPe0uvRctQT0xsOvkpKI98OzBu
	ryq2xTzdihcAw0hPXcgCW3v/c1pqWft3PBXLNIlw728R9JTSb3hf7pm1t7rQfu0VWE9ULTIA56RYQ
	1y9FQmqQ==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xc6mB-0002ww-4i; Fri, 11 Dec 2026 20:59:31 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xc6m5-008RT8-Ty;
	Fri, 11 Dec 2026 20:59:26 +0100
Message-ID: <f4808a40-f0f7-4bd9-832e-0a6a5c4b35e7@rbox.co>
Date: Fri, 11 Dec 2026 20:59:24 +0100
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
Subject: Re: [PATCH net-next v8 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Donald Hunter
 <donald.hunter@gmail.com>, Eric Dumazet <edumazet@kernel.org>,
 George Zhang <georgezhang@vmware.com>, Andy King <acking@vmware.com>,
 Dmitry Torokhov <dtor@vmware.com>, Willem de Bruijn <willemb@google.com>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, sargun@sargun.me,
 jlinbox@meta.com
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
 <20261130-vsock-guest-ns-v8-4-5fff852d325b@meta.com>
 <c43c3882-00da-4f21-b80a-306abed6ca5f@rbox.co>
 <aw82s6uxP1KqEKnf@devvm29614.prn0.facebook.com>
 <dfab1b84-d45f-462f-9dd2-1b7636709019@rbox.co>
 <axrtRr/Z92Kq3XNO@devvm29614.prn0.facebook.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <axrtRr/Z92Kq3XNO@devvm29614.prn0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 19:19, Bobby Eshleman wrote:
> On Wed, Dec 02, 2026 at 08:26:01PM +0100, Michal Luczaj wrote:
>> On 12/1/26 22:05, Bobby Eshleman wrote:
>>> On Tue, Dec 01, 2026 at 05:19:31PM +0100, Michal Luczaj wrote:
>>>> Are you sure a lockless (sk_lock-wise) reset is the right approach? I was
>>>> hoping we could "reuse" vsock_g2h_reset_unreachable() from v7 to finally
>>>> fix all those lockless transport resets. With this version, instead, we're
>>>> introducing more lockless socket state writes.
>>>>
>>>> thanks,
>>>> Michal
>>>
>>> I definitely agree with that goal. But since the lockless resets are a
>>> broader vsock issue (virtio_vsock_reset_sock(),
>>> vhost_vsock_reset_orphans(), vmci_transport_handle_detach()), I'd like
>>> to treat them as pre-existing for this series and fix socket state
>>> handling across vsock in follow-up patches.
>>>
>>> Long term I agree with using lock_sock(), but in this series AFAICT it
>>> mostly just prevents an inconsistent state that doesn't affect the user
>>> much (mid-sweep RX RST resulting in TCP_CLOSING instead of TCP_CLOSE, w/
>>> ECONNRESET). I'm just not sure I see a big enough win to justify the
>>> extra complexity of iterator functions, the extra mutex, etc...
>>> (additional ~75 lines of code) for this series in particular.
>>
>> Ah, ok. I get your point. Let me know if you'll be following up on this
>> locklessness or I should give it a try. I just hope my questions were not
>> taken as an attempt to put more work on you.
>>
>> Thanks,
>> Michal
> 
> Hey Michal,
> 
> Sorry for the late reply. If you are interested in taking it up, then
> definitely feel free to do so! If not, I do have a queue of issues
> locally that I plan on addressing eventually and this is one of them.
> I'd bet you'll be faster than me though in getting to it. 

All right then, I'll will give it a try.

> WRT to putting more work on me, no not at all. Those are real concerns
> and worth bringing up. Similarly, I hope my responses are not too much
> of kicking the can down the road.

Nothing like that, all good!

thanks,
Michal
