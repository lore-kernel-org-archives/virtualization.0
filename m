Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498276;
	b=Uu5dwZXNnqEPBDsEyGWfIpW/grEsMYbFQPu1XsxI66ewKJGOjF0jMQkcgWAdy2h0vvhS
	 WKoh+ECmRco5nQumAtID6QD7DzTutkdpaxFibAYd8yGRWBhDvZU1MOWMZk2i2OkP8yZhj
	 m08f7vv/k+JHh2hC2OIwdTcjO9Y7L2IwnuiE7Bgj7pFLCnrSHGH7VencGf6VBGZhXhkxq
	 fCwmxZM7Io+O/VTYpDdsTCfR58KQcn4WPv0y3WInaMaZHO6tbDC4C2yATboliiHH8wpef
	 Q1HXMtlvrfYmw/1BeH73J77xLwOtYE9lDpyy/v6eVatvo9O8S+w+7TZ+hx13iFPwh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ejzOl+H2z9Zuk4sfuHSynW73tusbKcqb2DfhoWHsfII=;
	b=iVxLvhUcKc+FElrcEoAsm2+Z9wtlCLXjRkG8A1SgkfPVqdt08wooiX23Tt6pwYlAwcxZ
	 pKfn05OE0zBgUmm3oVImrzyzN64ZkI7OBMf08FGcBxXQXrVt4X5WKJYMxi03S0+Y4Y98k
	 sGYQ5Jw3W/smyHn2fKeDngkNI5QmI99X8EZ5Kshg55S2HSmwkZ61HtTjk3Ha3yYl+dEia
	 YPCSnGcIvR+fVtLqRonUfVgyS9UW54a8+DPCkKFt79oSsk0/x8keu9kvPdvO7yE7MaqCj
	 MrGRUZNpn0zItoRyH6KHbFm7F1T3vZL71RRntYZljRs0X03HmgknEGEbobmtmmuPqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvcOuGgR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48CD606A31F;
	Mon, 28 Dec 2026 22:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvcOuGgR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E85711F000D9;
	Mon, 28 Dec 2026 22:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498276;
	bh=ejzOl+H2z9Zuk4sfuHSynW73tusbKcqb2DfhoWHsfII=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FvcOuGgRZTm267fjVhmbdL7NdutkVsadr7D/AHvHw9b4/ED2w7NwQrmi2eax2QOVa
	 CKICVuflXETqjeFdxLlMn1S+pWfV/32+1LQji22CMlBY/7XvDWbpoj9NxOukFaqe6t
	 pqMghEo4TycPCXRCnLm8DRzbLmbYOE5cflfE5T/qpPXlVK7Bw5lXp5jZ+cFuYvYxBE
	 INLlosb1SZ3kHv9robq8uttr+SdHOBeB/KUYYYoYCUi0z46CsW4RHhoKw9pzxRdGZn
	 DylnOxqCjbWhDx/a0pGnA3OE1IHjBzBwAzh/a5K3tncL0TjmJm16vaXmLobRfomQm2
	 h7ov8vK7/tuag==
Date: Mon, 28 Dec 2026 14:51:14 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: =?UTF-8?B?w5ZtZXI=?= Mete Kaya <omermetekaya0@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Eugenio =?UTF-8?B?UMOpcmV6?= <eperezma@redhat.com>,
 kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org
Subject: Re: [PATCH net] vhost_net: do not busy poll a virtqueue without a
 backend
Message-ID: <20261228145114.299232ff@kernel.org>
In-Reply-To: <20261228140258.290752-1-omermetekaya0@gmail.com>
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 16:51:19 +0300 =C3=96mer Mete Kaya wrote:
> Subject: [PATCH net] vhost_net: do not busy poll a virtqueue without a ba=
ckend

Please don't tag vhost changes as [net] unless you specify a reason why
they should go via netdev and not virtio tree.
