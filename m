Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019195;
	b=iz5phTUufUzly46Pg6N3Y+Kvr1vyHwEOdVw8GdRjokX2upd9gutGJWHhfJAbDs6DuOIo
	 09uLoNxwqaSDEIVFv3x3WwLbLf6xsXj6DyeXBHsD0liWg+s1YndPb3klF4U+4bXni8eR+
	 O+GlDz+ioJFgiOTl4HlI1koiMK5609nUF1jJVNynxWSIdw/ww4C5T5XdkquYTLpIbTWfW
	 Ee4RVlL2uJ+eny+xkdb0GOqyheQNz20F+yNbEzu0+TS3R04fy4NLMs3azB3t5S22klre+
	 H3sXWnpmI+4vZhMa6stizeI3L+y3VUU6UqTGjN5/HCkTtt16hR7HmQoCTgTzBDJwtZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5lllSdQ69fiWST8nsVzSfVwx/yvdEeRxgiIoEFXMWRI=;
	b=Xbbk1F7h0PYwq455xIriWgLYs+Wan48V4TotNtzBIoJLL5sdNHTIIfgyBsxbupQoxw55
	 Wl4im4AZ0G7ivvnwT6mBvW9/goh6WCS02VcLO4cvJV1kf+dekQE7LpbjGh2bcF8vKPpNn
	 jpK5knUjgRew1ZWvBMxu8IQHxCDBiYkFqvsTuD4Llh1hKAzAhEq/58WrbJ2X9re+LiSNE
	 jxofGumcl9vNFEjnL3axMtbSkgpCVNR9ReqDv3zcx0tKjuE3QLl/vTdI/ljj3ZszXlJ1L
	 a+eoQA0wbv7fp3bPCbxfb4Mp5UaNeGTtcWak3gk9OD3UPKwrfrx3gpv/1jVeBe5ATLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=og7BQNRV;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57143606A31A;
	Fri, 11 Dec 2026 19:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57143606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=og7BQNRV
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xc6mC-009HXc-Ic; Fri, 11 Dec 2026 20:59:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=5lllSdQ69fiWST8nsVzSfVwx/yvdEeRxgiIoEFXMWRI=; b=og7BQNRVwCvX1Ve+1UHVn4mkxi
	lC+qhypUkNHzPbxB2DH7kTRa6h+gQrpfUU750KWcX+4yw220KE9/ye0fCvG5ittXp5cJMf7eD5+lA
	LfGcdntMxlspvqcIVKVFNX3dyR8nkMv8wBvPed7AvvpNA6kg3OQDGu7Kag8Y5DKyU+YHn7k59fO1k
	BpERqj6Z5s/44RNPc7JdonTxl+qtTDVPR3QI90P97hivAE6J4Kw9y3uJDgFgVQKJ5t66YJYTpjbn0
	GRFezaoXCMkIBgkvqYpLHwXV4waRYnlGa00KsKbbatU2WfdMasDkkfG7aHKFU6/SfD7xn8ksQxFpr
	8cRiQvew==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xc6lz-0002Dw-IP; Fri, 11 Dec 2026 20:59:19 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xc6ly-008tyO-Qp;
	Fri, 11 Dec 2026 20:59:18 +0100
Message-ID: <e82ded87-cb80-40be-9898-a543af721df7@rbox.co>
Date: Fri, 11 Dec 2026 20:59:15 +0100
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
Subject: Re: [PATCH net-next v8 5/7] vsock/virtio: support guest device
 network namespace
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
 <20261130-vsock-guest-ns-v8-5-5fff852d325b@meta.com>
 <170b397a-0ccb-43d0-9405-a496f873309d@rbox.co>
 <axrwqczsNnEiEUuK@devvm29614.prn0.facebook.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <axrwqczsNnEiEUuK@devvm29614.prn0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 19:34, Bobby Eshleman wrote:
> On Fri, Dec 04, 2026 at 08:06:36PM +0100, Michal Luczaj wrote:
>> On 12/1/26 02:06, Bobby Eshleman wrote:
>>
>>>  bool virtio_transport_stream_allow(struct vsock_sock *vsk, u32 cid, u32 port)
>>>  {
>>> -	return vsock_net_mode_global(vsk);
>>> +	return vsock_g2h_net_reachable(sock_net(sk_vsock(vsk)));
>>>  }
>>
>>> @@ -616,7 +619,7 @@ virtio_transport_seqpacket_allow(struct vsock_sock *vsk, u32 remote_cid)
>>>  	struct virtio_vsock *vsock;
>>>  	bool seqpacket_allow;
>>>  
>>> -	if (!vsock_net_mode_global(vsk))
>>> +	if (!vsock_g2h_net_reachable(sock_net(sk_vsock(vsk))))
>>>  		return false;
>>
>> I was comparing this with other transports and noticed
>>
>> static bool vsock_loopback_stream_allow(struct vsock_sock *vsk, u32 cid,
>> 					u32 port)
>> {
>> 	return true;
>> }
>>
>> static bool
>> vsock_loopback_seqpacket_allow(struct vsock_sock *vsk, u32 remote_cid)
>> {
>> 	return vsock_net_mode_global(vsk);
>> }
>>
>> If I'm not mistaken, local-mode same-ns loopback stream is allowed, but
>> seqpacket is not. Just checking, was this the intention?
>>
>> thanks,
>> Michal
> 
> Hey Michal,
> 
> Totally thought I responded here but appears I did not, sorry for the
> delay.
> 
> Yes this is not right... both should return true. This should be a fix
> for the original host/loopback ns series... would you like to submit it
> or would you prefer that I do?

No problem, I'm on it.

Michal
