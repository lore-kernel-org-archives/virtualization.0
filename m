Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978076;
	b=5lj+5dGt8MI3Hdb7BDosh2lyJpYqBPAdgEMeKl6xHbnkozNLsTG94XUP6y1R13n9mjYW
	 UyMhGaAdKP7d8HSZgBoGk+UaWHp82lkyFznO4TH0jFyUSe4L7hTFeXREnySbxgYZDCfqt
	 vU7WhLBlg1pWjbUsGC4b4kbJzzmBfMpxtZuOca4KUjzs/wQiv2N+Lhy+skg1QziadCZPU
	 ayNpD9/CTOLyorddgJYXLqTJxQ3wI5FREvuIt6CwskyHsFUQ/0ZHgZiw7jxsyer4s+5Cp
	 tMr11MLRRlgaqcD/TMCmZl34B15TnHWtq0bpAuG+dwgtGKhVeLExRTMkPew87ab9sWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978076;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7yo1B/P6XBlgof/78ku213nmVvdC12fl7V+rBgfI3ko=;
	b=JE4BIFrZBLfS7fvpxu9RXs5hpNrpDU7lFFfoBl8l3BQJGJqzRWW+uEWvY8XDUiymO1+J
	 uShzZOOXbbP5/FNOT96SIkTnHZ3oGBQAvAJiMEj54hBheD80qFVCJfcb9+jo7KLg39W9+
	 I/xd8l3mN4VAt2BHTatvm303ZEYSjIsPiR45hFiUCNrelpl0Ow10Y15oIppn76EXG72JN
	 EuoDbmQxyl1gW6sCg/EPawQcxqoj2GS8/KfgVrPlm+pB5Thq8siZafLxdcRJI4DaRz56O
	 +Mj9sCkJvhY8AmAIYeDIxh1n3RHDOsxY/vEKb4HTO0yKIiMo2wagnzmlPEXV59miyBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyWYIwzk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B7C606A31A;
	Tue, 22 Dec 2026 22:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyWYIwzk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B839F1F000D9;
	Tue, 22 Dec 2026 22:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978076;
	bh=7yo1B/P6XBlgof/78ku213nmVvdC12fl7V+rBgfI3ko=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fyWYIwzkjumhGuAnpbvm38tFPkf6h8qvAdtiowVxeaiDaTt9OsBTXfQflV1ytqnXL
	 ewWth/rBNHi+QPFyatzjBlnAtI6cBo08kAJEpeVP3dCKT4HFBy5UIOvCNRWpjoaP6Y
	 EnupZL6LlTNaY3+I1YRdxPZER44tMu9NEbdwSpeIsjjIKdOfJTqJpk3P9nOHIXYkAj
	 EOWT/xohCoF2ESGbuPoWGYKbjM3diGBZ/m6GW5bZ/j4GHLSvRw6xq19RN3R0LxzJUf
	 FyLjGPd9KFysjHn2voIpMJXJdyXNKso32eMfGsYlhsAxuGsf498fhoku8n4BYhSPTa
	 zb1CRMB6grSOQ==
Date: Tue, 22 Dec 2026 14:21:15 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jonathan Bastari Thamrin via B4 Relay
 <devnull+thamrinjonathan.gmail.com@kernel.org>
Cc: thamrinjonathan@gmail.com, Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>, Bobby Eshleman
 <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Eugenio =?UTF-8?B?UMOpcmV6?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, Claudio Imbrenda <imbrenda@linux.ibm.com>, Cindy Lu
 <lulu@redhat.com>, virtualization@lists.linux.dev, kvm@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v3 0/4] vsock: account queued skbs to a memory
 cgroup
Message-ID: <20261222142115.6913abb5@kernel.org>
In-Reply-To: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
References: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 00:35:59 +0700 Jonathan Bastari Thamrin via B4
Relay wrote:
> vsock skbs built by the virtio transports and by vhost are allocated
> with GFP_KERNEL, so data queued on a socket whose reader isn't reading
> is not accounted to any memory cgroup. A socket's buffer can be raised
> to 4 GiB - 1 without privilege, so a task can hold far more memory than
> its memory.max allows.

AFAIU charging memory to cgroups consistently is more of -next material
than something that should target stable. Please strip unnecessary tags
and repost this for net-next after the merge window is over (in 2 weeks)
-- 
pw-bot: defer
