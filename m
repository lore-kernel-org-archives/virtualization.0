Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988511;
	b=1ioomihAXCMmCBSftv6lsacpVRE1c/Z9u3EpvpGPUXvh8QsAf6cxTm/R9tXM7CtpndZS
	 ag9Uf3VWOLWahWZt4zpnR90i20gMHDC6f7cP2qsD5bVJoYXgbfGRuAJndlnfr3BUp6MM4
	 h68UqZWfmv+72dYDQhxGgji4Sw7/7ca5VOROWQq2irTx6n5bW6Tv1J+gS2/yEZa+Plges
	 dVJlHltkzc//G23/iYn65azNuwxR7hI21j1sRSxIciKizXCn+uEV75++fT4kS78yeyf2I
	 lYW/JgrZOjq0y5wCWdcIxPvXF+zkmY6nIigZ5B+9b0z0VrHf23B7pDIY4De53gYA9PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988511;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=tHK18VAsGHa6BzM+lg9R7v4grPC3KDTM/b3kEh349+Y=;
	b=bAzuGdB3HK3TKX5rQ/8tZCAg1kIb7obx17EsfixR3RkKr5DLps0qXaYHL0RCZcOQE8xq
	 sd+GINJvrgZ25HXcQqYeOZtHLN/RSRtBgCQt9A64a7pVTxlpX5H+KvuTD6QV1ruIoP9y5
	 l2pH/IL1ax3FYGvHtkMPa8pj2NakNhUlMZU9dOS9OEPAxo0z5fKKzVhcvY7WAqUDC9yF4
	 7x3yQAxtqaRmldwPfebcQLuL8MyEi67cvvX0yvK9gQ4c5r691wR4bK7try4Lh4f8Axf6w
	 mpE4La756MP4hspsV7ofDk8QbkiOZLC8APUYMYHAitILS8x1PM7+or6NdqWhqNRUv/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eldare.de;
	spf=pass smtp.mailfrom=eldare.de;
	dkim=pass header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=pYnYhlgk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.169
Received: from mail-200169.simplelogin.co (mail-200169.simplelogin.co [176.119.200.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AE4606A31D
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 11:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8AE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eldare.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eldare.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=pYnYhlgk
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796988508;
	cv=none; b=AioSfET96VOWNx7+ThRx9joBMZkjLwKm4MoxL1GXYSmJ0OQUyL0JJOosTpdMJIgRqz7XWPK+tsFwqIHLs2Tx6z9qYdSODrtjc6lPsX365eVT3wPBKmW3+q53k/BtMTSRCPtXiXzuhXW4F1glWO82EHoJilx/a7YngnJn4Pl/H4nwIIktxpNto0WhvT51C0D+r5wRF9etXGuztF6+Q/dFiA7OZOUJBhpk5aqowVz9mrJeWtksbN2sYLUlZQzYuLD/pRRysiyNS/EiqpMGDb0b1Pn4/74AtsYYXRvFyHYr4AWrrUJuzKtNkzDdmG25IK5NMaiz5jZbdbPvg8Z7PXArzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796988508; c=relaxed/simple;
	bh=tHK18VAsGHa6BzM+lg9R7v4grPC3KDTM/b3kEh349+Y=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=PVfV4EoZUAPo/ibA5CQlUk8t5uhLqMUwTp/lNf+XxCxFVLreybtRrBtSHLh6mHdgkMlXpaF0Yvf87rmv5XFLeHHTxBt/s/yJ7MwCAVHvbTXHQXQQEwg6ugEQFF8Ma30KRGX5jU2VC1rHJQAT5Ko7D9BWAKse31Knr63vlTec2ftHFoPXj6po03N6cxq//kXc1FTlwvNKkR/RAdT9crHe2iOsOg0pwDcbsPsV1nykdiqn8yDaJbjbrZPg3SiMdkRI+JHt1lcM49uMsTnpHnNaDf9/kxSVfn9d9a7FAA5N1ln/EUHZWLIePLYrCwyUMl4klqC3mObXzo0dQvxfqhbIUg==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eldare.de; s=dkim;
	t=1796988508;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tHK18VAsGHa6BzM+lg9R7v4grPC3KDTM/b3kEh349+Y=;
	b=pYnYhlgkYW2inx4T7uc6gJ5inji4NsNrVZz+Ce67XcEHkBfvUBAP+Y5ZC+T7zsByq3AP3G
	HlkWQFoKXM6YkbmENSyF3/NZIIizmbfYwl1//Px0dAyBSZaSRULNKnUHQxyNXI1oWtXv9Y
	KyTU/6M1homPQunriD5rxt2U2vwksJI=
Date: Fri, 11 Dec 2026 11:28:22 +0000
Subject: Re: [PATCH net v6 2/2] vsock/bpf: release sock lock while waiting for
 data in recvmsg
In-Reply-To: <awRnkbbxYUw-ihGb@sgarzare-redhat>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: jrmmhm.kernel@eldare.de
To: Stefano Garzarella <sgarzare@redhat.com>,Michal Luczaj
 <mhal@rbox.co>,Bobby Eshleman <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev,netdev@vger.kernel.org,bpf@vger.kernel.org
Message-ID: <179698850856.7.5057621115579806184.1852399732@eldare.de>
References: <20261114-kbh3-1-022-fix-v2-v6-0-96b6029bbffa@eldare.de>
 <20261114-kbh3-1-022-fix-v2-v6-2-96b6029bbffa@eldare.de>
 <awRnkbbxYUw-ihGb@sgarzare-redhat>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1852399747
X-SimpleLogin-Want-Signing: yes

Stefano, Michal, Bobby,

I have less time for kernel work than I hoped, so I'm stopping here and
won't send the follow-ups I announced.

Michal, Bobby: the READ_ONCE()/WRITE_ONCE() patch for the lockless
accesses that my v3 to v6 covers left for later probably fits best with
the work on the lockless transport resets you are discussing [1].

Stefano: the two comments you asked for on v6 won't come from me
either. The one at the wait loop would have said that a failed second
connect() can leave vsk->transport NULL. Michal wrote that Bobby's
connect() fix [2] makes that case moot [3], and I read it the same way,
so I don't think that one is needed any more.

Bobby: I offered a patch for the unix case I described under the
ingress_skb patch [4] and won't get to it after all. I have a draft fix
and a reproducer; both are available if someone wants to pick this up.

Thanks for the reviews,
Jerome

[1] https://lore.kernel.org/all/dfab1b84-d45f-462f-9dd2-1b7636709019@rbox.c=
o/
[2] https://lore.kernel.org/netdev/20261130-vsock-connect-close-v3-1-7a9abc=
4e3474@meta.com/
[3] https://lore.kernel.org/all/6bdfe6f7-aba8-4fb8-ac24-62fe020e1422@rbox.c=
o/
[4] https://lore.kernel.org/all/179628461880.7.9850109758188110811.18292544=
61@eldare.de/

