Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639912;
	b=0684y8MlHZIhK/+UiV1/iARSw9wFSV2uyPqz2wK5oa0vdhhZ+h8kL3RsF9XL0THa3a6U
	 3BzHKjnKErIWQvK4A22xmTJFomFVlciqebKt959YvYanoCni9TsEQvzIpgwH5rokHZYKv
	 Rray7Rdqb2nNKCqeTv8DH89td12q/i/Q4HPxQ4GnjuAnsill8+m7En4esHAKZTtHVU/m9
	 8opicuJDsluDEjeJsp1wpVP4uQ50GSDsQTi5MU77qNjLPwAyKr4VXJQx1rpbFtLSIJjrl
	 tz+rrG+jBSg+wNP4fItBaVy29Z5i5UkpScxJx9idHU5EKNLWyfDiwain2TBBJWqWMxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qcP14dAoVHSrzTq+iyNCx9wVQ0/Wr8uMVLlusch5tS4=;
	b=uoaes5WJIsYitxU2yfcgKW6TW0mAzf9nQhUUTqSnjto6Qoq/Fpe/x3nyUmnYO41rQ6XH
	 e03G4oHQp9yTB2OAN+SwxiCNiTgltum9lbGunVcCMC6lIwQwQrAlH9W0F7CndzyzRECoA
	 FjHOH8y2Kr9GqgcFP7WtWoLkXmQHcQixuWaalJVu+wQrQMEECiBR2FgCv0vnbnaSs2NCO
	 0omAQKvOwGMIMQetk+2VdG9KpXC57RbxF7iNN320Wd8lZXlagJb2Lch5aYNCegMdvqY4q
	 x5DVwmKuH1wD11Kzg0VhKF7Y3VIMLRiibL+1ZIfkRFZFjGcXHQrMiBQumsuk5xc4zMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLAvq579;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AA1606A32E;
	Sat, 19 Dec 2026 00:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLAvq579
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F8E1F000D9;
	Sat, 19 Dec 2026 00:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797639912;
	bh=qcP14dAoVHSrzTq+iyNCx9wVQ0/Wr8uMVLlusch5tS4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WLAvq579VKUYdNhnutsF9HiwGsoqxb43pu41y/wt6jhKe4FUkMAjA0qak6CyWarBY
	 SAl5W67wlanKL93HwZGb4UB4WSxd/yopEAshfTOGhpWYHvW/lsq4Hs7h6r0z70wjNJ
	 sNZAazWGQtlvlkop2DByO2KwEUVisb0iGmbpBYjbOEKPJfvs0sF2MTN7P7e1xcgczW
	 g45IL3XeOCVxjuYcnTVuA0dij9ZryAjT+z5H9kyMOsTQXXv4MFa8cuC7W52WBIQS4j
	 V+gi8Ddao4jF4zsc0Dkx5s5TUXDORzTOYbZMGuF968fGuw+3JGRJzoBny6IUR9agvm
	 b41zK3DAqIETQ==
Date: Fri, 18 Dec 2026 16:25:11 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Cc: james@jamessawyer.co.uk, Stefano Garzarella <sgarzare@redhat.com>, Bobby
 Eshleman <bobbyeshleman@meta.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew
 Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, Stefan
 Hajnoczi <stefanha@redhat.com>, virtualization@lists.linux.dev,
 kvm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] vsockmon: require CAP_NET_ADMIN in the
 initial user namespace
Message-ID: <20261218162511.3b9b2d30@kernel.org>
In-Reply-To: <20261210-vsockmon-init-cap-v2-1-82fcae488abe@jamessawyer.co.uk>
References: <20261210-vsockmon-init-cap-v2-1-82fcae488abe@jamessawyer.co.uk>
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

On Thu, 10 Dec 2026 12:02:25 +0000 James Sawyer via B4 Relay wrote:
> +	/* A tap may only see what its creator was allowed to see; do not
> +	 * let it be handed to another namespace after creation.
> +	 */
> +	dev->netns_immutable = true;

I don't get why you do this, TBH. If root wants to give someone 
a sniffer for the whole system - presumably they know what the
implications are?

> +static int vsockmon_newlink(struct net_device *dev,
> +			    struct rtnl_newlink_params *params,
> +			    struct netlink_ext_ack *extack)
> +{
> +	/* vsock taps receive packets from every network namespace that can
> +	 * reach the sender, and on kernels or configurations without vsock
> +	 * namespace isolation that is all of them. Namespace-local
> +	 * CAP_NET_ADMIN, which any user gets from a user namespace, must
> +	 * not be enough to watch other namespaces' traffic.
> +	 */

Looks a bit sloppy. Don't explain what the code does.
The first sentence of this comment is fine (explaiing the why)
second one should go.

> +	if (!capable(CAP_NET_ADMIN)) {
-- 
pw-bot: cr
