Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844475;
	b=J6mSKDu2OIKEfQsPQ9t7giLu0eWU4dhGz8MrDfaThzvQDdCaKB20W0WYyELtRXcxnfaC
	 zSkr5apPeUSuzNiRATfHf4yPIKY69e9x+x/NOg7GmRbu7t2FJc103NZJbrkfBhaUPczub
	 rfWhjeKLwUwIhC2bscP13OR4WjtzUAMrGX7Unp9LN3Ee5ld2CDLeXZWRCd11M4ptQY25h
	 9Oqy9X8u8V8PjydPyjWHXa2Lk1hVqBYK4RYoQmjtyAcg9+BZIkgbV2G4tsUZUwGwck3XA
	 7QtCDpBEyTp+1RYiIgShrkJz/69s1yHH7cUa2kjsh7HfC33K9GmWOfB3YcF6tongP+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844475;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TQGYeVOaB87WcZYmpgH7e3clSzMfqf+VKnjJBMZ50mw=;
	b=a3W26Q7DLNC0rTi6yzpVIWJ4wv24WdJS6iZzR7Pl2D8O4wTsVNHO2V49XNwLbowRjath
	 FlzaUm7K7fWmIlQK7r98JYEWksOkx/1gIDbFslYqJ2mHr3pRXxz7oe9T+Lc5KfWzrCL/k
	 jslRk9muiPI9yqcjKuHQY4IkjWMkIcM8VC5BgyjMyMv+/wBiLjGj4NAxYTypCVCtREYKI
	 U26u2xRgbZF4MCUxf4kJoSHfwRJEWkjj6mwIl9HBYWiIhC4ZiJ4J94+W0lgcwKhAUMVUB
	 skexHUCx7qjlKrckh8r3d4pJCGl0smd+4DfBKUzR0LEct3LVIAbbHrdJMCgrUG8KtXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=osdev.it;
	spf=pass smtp.mailfrom=osdev.it;
	dkim=pass header.d=osdev.it header.i=@osdev.it header.a=rsa-sha256 header.s=purelymail3 header.b=JggwrDzh;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=f0UyNLiQ;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A152606A334
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 09:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A152606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=osdev.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=osdev.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osdev.it header.i=@osdev.it header.a=rsa-sha256 header.s=purelymail3 header.b=JggwrDzh;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=f0UyNLiQ
DKIM-Signature: a=rsa-sha256; b=JggwrDzhtvFGfdngGFmPUnnw/cJtEFbItIDuQtK57jkvu7g7FWhwHZAG3zFHmGQtt3EnPPffsc4rmLIqu4onk3K5MSwc9MwR1phXVwX7zrH5HQURtcLt9xq9lrw/b7/Q9Mf7whoFlDxtjNmG1TJvpPsr0e0Zozof51Re10c8eHRkZP7L9jbcCRJVmRKRfuo/RBxfUb2jdnrSzrTcfjV8mmKwzZUfIurPIl4ob57HMG0YsgmdQ+OPlt/VPR/GQbMvCz2VIx1Y3xN0GNTswdhi8c7RUN/VecCCVNDzjBsaegGTz7hrBZ0KzLqikJfpm/ITIh9CBmU78m0DUy8EXXkgjg==; s=purelymail3; d=osdev.it; v=1; bh=pBrkeFD41ZUTFb+AQZwpCAkTC4jerYj9Ctz+hHutyS4=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=f0UyNLiQPaEPALVYoeC13vXYk9mga2ccXL31LDCLbbxtCApW8QCiU2xLJnWM045UE8cL+NLLf79nxjrNQtqE9drJ/wyeaEAI1zfU0dVHHseGnJPnnIaVNOvz7iksJJ8M7k6U9ZU4PMsOhDE/9FgDbVRWMPZpF6GiR/rX+m1ax+8va2rQ8I0eqK3bzW+ITHJAYKyJbqym6cCuB1VA5lhlRPzBUPlLFuHpB91Dgh6w1tCFmTH2W+AkwyT4M4R2E4YTsmgzlUQSRhTrxT6PG7y5lfwWtLdmYT8bxI/9RrV3ZyhMK3gb3f8M+l2g7BUnaK8qNN5u8gIlPhAl2dCvoR3VMg==; s=purelymail3; d=purelymail.com; v=1; bh=pBrkeFD41ZUTFb+AQZwpCAkTC4jerYj9Ctz+hHutyS4=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1915243:72369:null:purelymail
X-Pm-Original-To: virtualization@lists.linux.dev
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1364916417;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 21 Dec 2026 09:13:52 +0000 (UTC)
Date: Mon, 21 Dec 2026 10:13:47 +0100
From: Stefano Garzarella <sgarzare@osdev.it>
To: Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Donald Hunter <donald.hunter@gmail.com>, 
	Eric Dumazet <edumazet@kernel.org>, George Zhang <georgezhang@vmware.com>, 
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>, 
	Willem de Bruijn <willemb@google.com>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, sargun@sargun.me, jlinbox@meta.com
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayjsifAxj3psIYX8@sgarzare-osdev>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
 <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>

On Fri, Dec 18, 2026 at 02:40:44PM -0800, Bobby Eshleman wrote:
>On Fri, Dec 18, 2026 at 10:03:35AM -0800, Bobby Eshleman wrote:
>> On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
>> > vsock network namespaces let a host put each VM in a namespace of its
>> > own. A guest has no equivalent yet. It has a single G2H device that
>> > cannot be assigned to a network namespace.
>> >
>> > This series lets a guest move that device into a network namespace. A
>> > new generic netlink family, "vsock", supports the command
>> > VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
>> > by fd or PID, or else to the namespace the request was sent from. The
>> > namespace's existing ns_mode then decides who may use it: a "global"
>> > namespace shares the device with every other global namespace, and a
>> > "local" namespace keeps the host connection to itself. The device starts
>> > out in the initial namespace, so until the command is issued global
>> > namespaces see no change, and local namespaces still cannot use it.
>> > There is no explicit unassign as assigning the device back to the
>> > initial namespace is equivalent.
>> >
>> > The command requires CAP_NET_ADMIN in the initial user namespace, so
>> > that an unprivileged user namespace cannot claim the device.
>> >
>> > Connections that can no longer reach the device after a move are reset,
>> > so that a namespace which has lost access cannot keep using a socket it
>> > opened while it still had access. They are reset the same way as when
>> > the device is removed, so to the old namespace a move looks like an
>> > unplug. The assignment holds a reference on the namespace, so deleting
>> > that namespace does not move the device; only another assignment does.
>> >
>> > Because a move looks like an unplug, swept sockets share two known
>> > issues with unplug and replug: connect() can fail with ECONNRESET and
>> > leave the socket SS_CONNECTED, and shutdown() and credit updates can
>> > still be sent once the device is reachable again. These will be
>> > addressed in a separate series.
>> >
>> > A socket swept while connect() sleeps hits the same connect() vs reset
>> > race as on unplug, which is fixed separately in net. This series builds
>> > and applies without it:
>> > https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
>> >
>> > Transports opt in through a new netns_assign_allow flag. Only
>> > virtio-vsock sets it here, because it is the only guest transport
>> > that I am able to test against.
>> >
>> > Based off of Stefano's original series:
>> > https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
>> >
>> > Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
>> > Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
>> > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
>> > ---
>>
>> [...]
>>
>> @Stefano, @Michal: do you want to give this version a look or do you
>> want me to send out v10 with the Sashiko changes?

Really up to you. I'm off this week, but I'll try to provide some 
feedbacks if I can. That said, it's top priority for me next week to 
review this or v10.

>>
>> The only kernel change in v10 will be the tap device net (pick
>> sock_net() for tx, the device's net for rx).
>>
>> The rest is other odds and ends in vmtest.sh.
>>
>> Best,
>> Bobby
>
>CC'ing Stefano's new email.

Thanks for that :-) I still have access to the other for now, but this 
new one is better.

Thanks,
Stefano

