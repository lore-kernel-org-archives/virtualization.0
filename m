Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303170;
	b=fo6AEb7BpEDFkhwq7BskBGRUUKa1yBo+ly/aTC8/rUEmgAZLkjfkA4/DQ3txgF1rVsb6
	 Bg379qX/OHWLk4VJHe9czRcDED6+3ot/Y+2PVAlGtRpc23P3HJOcLet1qomJc9TO4AE9/
	 qwKYLPMVWGOwkiiLgXaJmnfj0IhaFRZpblcGgCSmui/0rzoU5qgijMAQOANBO5KjbyqCU
	 W0xUlzWNW0DgQSGGHhVUf994CAwGmWt27WCC+ZbvjOQDjQbo7Im1Zo440BlcYOVGSMgO9
	 g8TNI+/DjLAF/wKKU14b4d843UE3QUiXpXxEQcEOc93n4MfeL5MMc3YvrppN8fo4yNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=lnGQ1q3xiHD7u9nAAHtzlQc+Nueo7hcGdnTKiZYrW2tcBpRO6NevhBKChlZGSe6Dbjt6
	 un/OPIuK+yikMa+9H2BpS4Sr4ZGyFM8DWXc0kdVjly5JzCByrJLDBxQU4RvrgeWow1ltF
	 QALMNKM5BSz4bA1XeCJIAEQgs56kGdDU2oFSzAEB57QEJPRCqY2pyW7H6kkzFh90eLTt/
	 ENMYkC4HKXO2agqMctszrzGvcB4EUkUzo+39U53m/uyp5QJSSfIv8yoEV50a2T+raxNlg
	 ew0KOvgD7ZZk6LaVJvNFJ3Wlg4wX1I2JfPXfmAahze7qrgfyTofYHICepxm2GFiqXeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkiNAip8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D72D606A31F;
	Tue, 15 Dec 2026 02:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkiNAip8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87C181F00936;
	Tue, 15 Dec 2026 02:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303170;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MkiNAip8ZVHc66jttC9pBJ9qaGWmhP1H1+islQDDbL+UtiK5l3byzWqub0Auahbh3
	 rZxLUQuU+l9zOXtDYtHvZGSq6P3RWWqIlqoCQV+FAZCKUfHBSlleYun+Dc4GtPgH5R
	 tUA95pqlz+kF4cDjZjjD4BWwYAV7ZMbKCXiIh+BoBbI1Fzz4sT2rX3rV5De6zLBGuR
	 HpB4wECXCbhBqb+ZvyNxj9q4RVxRhWdx1xKo/Sa7byMC0tqGLTFkpikdOTxmzF2DiD
	 RwBcLuAJ114mQbLLQng6kO9K5TMZTnEOnrIcV/pCezBDHe8fj1mHB32KTY+3R9CAib
	 VPQWWGIhHXtzA==
From: netdev-bot+sinfo@kernel.org
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Date: Tue, 15 Dec 2026 02:52:49 +0000
Message-ID: <179730316909.3294.2093993072176788996@kernel.org>
In-Reply-To: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
