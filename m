Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402244;
	b=afadRkM2bUHfRVy6mnQsbVbeV1FoeWaPwcp3+4+sGoh1JevYAgfAF3HGdTqSxyLrycCN
	 vQrkQPzKyr7KhyA7/L8Lrqji3s24jT7ZTJS/SHqNWiwZnimDnWafGA6krqlarRKorz76l
	 eSETyHFB+/ZAnL5wthZfebpR7+J8F5b0Lv1H15ZCS8KcxvBnuKNnJWcpEelg9kQ/ZjE/s
	 mBTL1ZNq6rgNK7+MonF9mdTft+95KYVLcopak6i7s6U/aVjamy+2C1il/N6T9YYPOlrml
	 +egslo/gHMTk9W3fFyF0Dh2xm+NFkifq3y926SAMEJAIiX21R84f/rvXk4e2Ix30C2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=sc7fh/e0LNjp2F/zMdpy6Gr2WgVgUz+jvT6usxZio2ZcQtiO9sF/21Fti25HEJhlNu0f
	 2EQYwrjwPudFRuS04ABewecXqS1R6qJ3RHz4OrQdMn6+gUclmEhQP7ucVxD4Uw621bYIb
	 /VO/WqWuGa55MTOx7DVe2IePW70WcdXgKZGgmYLCEC/SgywGXN7R3GpFHeVIzvopCB+yO
	 3pkWcj5GjidWgV8A33i9w+hdfJTizZ6xqskY6NnJI9hc20UbjFHTzjrg286j0p9LeQ9Nf
	 gKA3Jdr/GDijN/IY0WbzZhXTR+fiEpit5ZAg2VoGnPdK6KFu0WQoPNa8MOy2MwCceag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ioE/469T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D14606A336;
	Fri,  4 Dec 2026 16:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioE/469T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8C41F0092C;
	Fri,  4 Dec 2026 16:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402243;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ioE/469TIXA/3ZNLUp2W5zL8NbpA38N1FUBPo6i1yT0j6hiIxObsWhQP2zuwSNPyJ
	 +fG7sINYTo7tW+Ik7uJfwBZu6rGPVXUCzf9Nx1ghYUPL2KfsFIJl5DwSt6wogNlMwW
	 i1FcZaRzludagaPtzeZhsZKFcXGGG57QNzIqSACbdU5mExUmH8uBRHdKe+2RGDDDQt
	 YdCY+2xNPFU+okccgAHIPJ4Z85yVawHgOBl+pYXlyb6Pw+c31jzGRw5CiLsiRA5imm
	 H6Hkd3zJ2HKPpR3jbR0e0MM29XzsTQ3syeBRT01Sm/xKsrI1uLU7TvzQZpePaCpU8L
	 mboSazLEgGFnQ==
From: netdev-bot+sinfo@kernel.org
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com
Subject: 
 Re: [PATCH net] vsock: avoid narrowing the receive queue length to int
Date: Fri, 04 Dec 2026 16:37:22 +0000
Message-ID: <179640224249.3305.2809250812772533091@kernel.org>
In-Reply-To:
 <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
References:
 <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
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
