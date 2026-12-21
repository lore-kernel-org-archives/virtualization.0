Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812417;
	b=tYFucXAkg2wdewIvc6A633fiNSg+6DrClmJY58CNgAM/EQ+64DXpFSDwVIE8r5KTdzmI
	 rviniHPJ3sYopjfNSbW9HdYRMC372HpvjvbWLRQRGpQ9zBGXke1hswYIFXrPaMYQncE9S
	 R4lTyykUFbQmZ+x+p+NJbPebeVoEOJ9R6SZkrzDUfHcYYbUD8MC4XMCJDgiL8e5NRfV76
	 wKp0ydC+Yg85oMzNrsIrNIsVZS6bAmVVd0kb+ZcFqbzEO8XGux4+cgnpnIU1DfcJIZC0r
	 2Dldz8sP+zZlzbSPabMKyG6YGSqydiGl0oiySTzjF72lUNf1u99bhaydif2pNEdkrUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Hzki5syyry9q3frEUV700gmLQUpw6iIrlGZRvtMEJLQ=;
	b=BGjGieGMz3bbEgj0U4aGVk/BARD2bj4UVsNHPWXUY+aHgtsog99DJ0bN5t2b1NlWxeYP
	 ywV/kqXs2jxLhdOOOFQCddPIapYecsH462oKAfggrgMradGSHtTjeDjHuey7FKCg66H5a
	 7/IyMvKRWu85O9XULtoQvUjM8goc7F2C4Q0Ixf+g6c+GJQ5GxgMYTkSS9dhmUi7JwRUV+
	 c5u0kSQIo61ezjZ+htVh7SxhkA+aSHE0OpujBPJcldrEtQWWEJIt71Xsh0GCs0CpDI3NU
	 5dBt0a/c+kIR6iFyQdfw37GdV2Z6FdxgNdMVtGs1f+XrKs0HunG2S10p3f49stMqpxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="VNZ/v3UU";
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573A7606A31A;
	Mon, 21 Dec 2026 00:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 573A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=VNZ/v3UU
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xfR83-002FJf-Ul; Mon, 21 Dec 2026 01:19:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=Hzki5syyry9q3frEUV700gmLQUpw6iIrlGZRvtMEJLQ=; b=VNZ/v3UUzm9UR/TlqMIzHZuA/j
	gPaLigspgrVJeCCAjagrnvo6/UTHFBjMh09kHQM1uKrH8muAc6XojmegpwngLTRt7hs+xf8tVKnFH
	90z/B563sJ5FACrqKnTi0et3VuqpNqtYeY1dJmSF2ouZMrp98DooKAouXcOJjVM2Kd3HXPJVgfgoN
	dTi6yv9upXiB+FvLHfLAMhSv1SOUcVuZi5oyOuHIYO83qGbnoSIoJOPaw9mfqQ+QStvxsXfAlFmmA
	eTA+OC6CD/W4tE5vkWI5MotxIhJ1zNW9A5v1Is3ptVzoQPmKH7SONwq24kFat+fha1Ox1zBdWQ8XS
	BL5oeaIA==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xfR7q-00074o-1H; Mon, 21 Dec 2026 01:19:38 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xfR7m-003hBe-Jt;
	Mon, 21 Dec 2026 01:19:34 +0100
Message-ID: <4f00e533-1cb4-4197-905b-f4a6c486ccb0@rbox.co>
Date: Mon, 21 Dec 2026 01:19:32 +0100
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
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to a
 network namespace
To: Bobby Eshleman <bobbyeshleman@gmail.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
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
 Dmitry Torokhov <dtor@vmware.com>, Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, sargun@sargun.me,
 jlinbox@meta.com, sgarzare@osdev.it
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
 <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 23:40, Bobby Eshleman wrote:
> On Fri, Dec 18, 2026 at 10:03:35AM -0800, Bobby Eshleman wrote:
>>> ...
>>> Connections that can no longer reach the device after a move are reset,
>>> so that a namespace which has lost access cannot keep using a socket it
>>> opened while it still had access. They are reset the same way as when
>>> the device is removed, so to the old namespace a move looks like an
>>> unplug. The assignment holds a reference on the namespace, so deleting
>>> that namespace does not move the device; only another assignment does.

Only another assignment... or unregistering the G2H transport, right? I
think net.rst says so.

>>> ...
>>> A socket swept while connect() sleeps hits the same connect() vs reset
>>> race as on unplug, which is fixed separately in net. This series builds
>>> and applies without it:
>>> https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/

Note: v3 applied to net.git as commit a2966c7be52f ("vsock: only undo
SS_CONNECTING when connect() fails").

>> [...]
>>
>> @Stefano, @Michal: do you want to give this version a look or do you
>> want me to send out v10 with the Sashiko changes?
>> ...

Did my best, but ended up with just some nits in #4 and #5.

So for the series
Reviewed-by: Michal Luczaj <mhal@rbox.co>

I did not run the tests, there's some conflict with
https://lore.kernel.org/all/20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com/

Thanks!
