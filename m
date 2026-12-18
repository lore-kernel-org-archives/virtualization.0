Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633651;
	b=ep58hGwmnIjyOu3q+FQrfPjNtuh1UwEKxEKQ3/FBZpnsMecznLZxN7nJImlM6Y0o3ELm
	 yvAhJgZIqdLclYiomZBdLYvYh5U7wYytR53yXKNq2+mZQunh76EB0q7Ma++ItRu7Rb3Kh
	 UJ4efbsDZY3sgeVeiL1DkuYNrepi9agnbJQsPyUjjfkIsHlcSsl1MksclYq9BlT+YsDmz
	 0yIKoNAGuHvlrt3QNQ3s7aipm/8s1/1BqMrM7W3NDkbQUaoU9muf/05odomKJ+tsntKK1
	 X4X4/W1UpZ+3osiuCEP5UFtynZP/djCPdbL0T6bwYlXRm2G2uzXI9CsELB6FmFStH1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JIf2pgSQIyKYeU2D/dJluOIpiSmOqBw9pTbHipfgWdU=;
	b=05orLvBFG9oVl+R99b1pTbi3tPv9VMI463eDYDg0ilxiefPYb42LBNh2P1O+ga/KQcCp
	 P1EY9jMTpzluSz5bkm3XwSwE0bJQGqaGZVMtf56ZSJbt6Ex1k2wAHgcCDt1G69DegueOJ
	 SwINS1Q7KV+uRsC04u60ydRfILLAYKgIvDrHzA+0ck5hR5tXioxZaiQkL7jVzqqRVRstW
	 08vx6pA5FUrIi+CPkcEYpetkH/s2+aggcXKI9IsqsutFOaAvD/vSMj+LRaLCeheJ9Vn+i
	 rtNpwsBOctkmRjbxag/KrGc0pkjj+nGcObwhnoXpQkutmlWoXPzFqwO3iS2ru9lVCxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWqxSTHI;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4C0606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 22:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B4C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWqxSTHI
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5430f70c827so25180631cf.2
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 14:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633650; x=1798238450; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JIf2pgSQIyKYeU2D/dJluOIpiSmOqBw9pTbHipfgWdU=;
        b=lWqxSTHIKJTm3U0TCp/pl48yDZN+O01ytS4UPIK/U1OPDBzxcUs/d4bH6vC6hFXaEZ
         uTF0hcurfgswFOb2et5mPixA9+0GdbsOy7W7FjTplif2qYFa3cB8TnFu1f+7FteKIN1Z
         JwwuYPC7q0leXXpZsDacl53ONcz3MKhc8CM6N0/5xLXJFHpiq76PITflQn8+QoPAMnau
         SWMjVcvH8CtDjQc6W0rqTYHS0+qqILRehDns5QHy/EkOFAMY+tMf1o/15sRfFx9oiQ9D
         lrrOScXatfQigyuM/9BDRYm/kJG3YoKnbNkhURxwL/Z+hlUQHPvq9IJmhSYXy7dT9KQU
         dhVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633650; x=1798238450;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIf2pgSQIyKYeU2D/dJluOIpiSmOqBw9pTbHipfgWdU=;
        b=mbCOH9OYl5sfR4UyGEJp/gFtpzim+34xbQX0s5QCtCGw8WI9d5RDKUuDvIcVQY5QTj
         g8kjCvarp0a/Mc9lc2ZTPOiM9I9zggA8Gtb+FUZd+vbpgAwd5QfLd/jVHp5iAQtQFJab
         ksoUxB33DJ11ERLIN5WVqPT78BYbwlr3aDxBKTS2jg5E98oMBEjnK4mv1FVh+XpcCrRU
         2Jq5d0XlSlmHBBl2nHtkabyWy2HvdGg0qmQyTjykj43uZRo+JFh8/TKR6vMZOfmFA4FF
         6d3755Ou7pLsw/GzSFf/Htkd7eOxp1D9ZRHSdURxCt1ib5+uIVOj02lh1u3aVQ57tO4n
         bwkg==
X-Gm-Message-State: AB4q+uFxytu0LqrmQe673Nc+IYigkRZlOhxZjFeFUdIRUPn55YC6x7Xo
	mmkdofXoYb4Vq6cGhIuM89km6mr4tfOQBG9DYd6e3OYbJiTi7UCm+gbW
X-Gm-Gg: AZFdTZesbNj8+mXfn0tQ6ulUoU294FcCwNT57QmEAxk/PTmgewZC8XCjQpxmgIhn183
	kc0xGXaZ/oPV9wfnXiITYvtXpE7eQyV+WQEqaNtI4nH6X/+NsU6u0l5FJDhSl+rT0EakJjR+pGG
	yBodW4CVDSU9XNoLfHum64ewRFvHH41I43e/j1s991z375tiXvtCUBsTjIcypnRAbJVEEYOYZ89
	xyNCkH9pdXJFtr7anX2/nxmKc0QG03zBt/rm9AosQF6YPsrwQrL585QcIpWrfA8nrhw/rFzbhVD
	GDaLAye8j+djtpBGblXE0Aq00Tp0lD0QHmv5SmG2gQn0cOrrqW+C8SPt0Dh8M9kkKMiBWLga24K
	Z47AufUdrs4DDqbhW75Ff6U6TciyLLMTwWVDZPrJM6VYMktpDiGbZ2ZXrevsEh0kIj60GL3J78b
	0Rb/JM/67JN1HNHgwxMM+Qc1Ksn2eoYddQ4lXp1ILE9xOeNltdhfvUNez8kli2lwV34qkDIfuLu
	QolE+syisw1pfaz6sD/X9wdyaQnEkRwRxQdU7CG1iHiiVM7Av7sZ+t42JdLJyiAqvYLS7wW1w7d
	FVS8wpwSR20ZkrROuVtLrW7sJOUSbX+TGFv0r+LA02RM+A==
X-Received: by 2002:ac8:5f8d:0:b0:55d:3122:d2d2 with SMTP id d75a77b69052e-560508e93admr122484731cf.2.1797633650436;
        Fri, 18 Dec 2026 14:40:50 -0800 (PST)
Received: from localhost ([2a03:2880:ff:4::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0e58c2sm79716401cf.28.2026.12.18.14.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:40:50 -0800 (PST)
Date: Fri, 18 Dec 2026 14:40:44 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	Donald Hunter <donald.hunter@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	George Zhang <georgezhang@vmware.com>,
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>,
	Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com, sgarzare@osdev.it
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>

On Fri, Dec 18, 2026 at 10:03:35AM -0800, Bobby Eshleman wrote:
> On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> > vsock network namespaces let a host put each VM in a namespace of its
> > own. A guest has no equivalent yet. It has a single G2H device that
> > cannot be assigned to a network namespace.
> > 
> > This series lets a guest move that device into a network namespace. A
> > new generic netlink family, "vsock", supports the command
> > VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> > by fd or PID, or else to the namespace the request was sent from. The
> > namespace's existing ns_mode then decides who may use it: a "global"
> > namespace shares the device with every other global namespace, and a
> > "local" namespace keeps the host connection to itself. The device starts
> > out in the initial namespace, so until the command is issued global
> > namespaces see no change, and local namespaces still cannot use it.
> > There is no explicit unassign as assigning the device back to the
> > initial namespace is equivalent.
> > 
> > The command requires CAP_NET_ADMIN in the initial user namespace, so
> > that an unprivileged user namespace cannot claim the device.
> > 
> > Connections that can no longer reach the device after a move are reset,
> > so that a namespace which has lost access cannot keep using a socket it
> > opened while it still had access. They are reset the same way as when
> > the device is removed, so to the old namespace a move looks like an
> > unplug. The assignment holds a reference on the namespace, so deleting
> > that namespace does not move the device; only another assignment does.
> > 
> > Because a move looks like an unplug, swept sockets share two known
> > issues with unplug and replug: connect() can fail with ECONNRESET and
> > leave the socket SS_CONNECTED, and shutdown() and credit updates can
> > still be sent once the device is reachable again. These will be
> > addressed in a separate series.
> > 
> > A socket swept while connect() sleeps hits the same connect() vs reset
> > race as on unplug, which is fixed separately in net. This series builds
> > and applies without it:
> > https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> > 
> > Transports opt in through a new netns_assign_allow flag. Only
> > virtio-vsock sets it here, because it is the only guest transport
> > that I am able to test against.
> > 
> > Based off of Stefano's original series:
> > https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> > 
> > Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> > Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> > ---
> 
> [...]
> 
> @Stefano, @Michal: do you want to give this version a look or do you
> want me to send out v10 with the Sashiko changes?
> 
> The only kernel change in v10 will be the tap device net (pick
> sock_net() for tx, the device's net for rx).
> 
> The rest is other odds and ends in vmtest.sh.
> 
> Best,
> Bobby

CC'ing Stefano's new email.
