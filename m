Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127341;
	b=UdUZdlu+l+dqymLz3il7hP0J8H7u0m1QwSr0518rwcgT9VY0B83SmIZH9nLMPaMINoFo
	 9SNvVUQHEH0BfIoU69NxyWa84BWc0qoCJe+I7kdvPNm9HnU7v809wkOhIULbRt88X4M9C
	 RfYhNYEfBEVpTg4FDoZPzblrzBHzXMQrlVLO0eCU6h4wpAP4Wmho9cnaR0YVfvC6qDknY
	 v7QuQxBtqTTxmGpuXm9NEuiSiY5MJKEbBGoOUy+/g3fGijsMU/p/YSbgpntJ/khqpT+ff
	 gilDVsJzduyaEscde4D/DrUsa7AAiispqnOp8BJMTiHvd1w1I2Y6JcZqt9MyP17tZPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=3EmxNcOA21vkSYQTxAssy3XIr2My9u0MlufQzOVCMtohSvPmB1URwOrtebocXQGJI+9Z
	 AhWZmbfPlXcrYdELhll96yq/Ws50hmR4wxlwQZN2+4uiejaLdeis2NeCbKUs1nnQPxWGd
	 /M3qBGSvQbu/i/fOe+VveR/SFhSJGJEh/DJph82l87ywc5ft6ouiZMnC9OXKc8TMAnx/A
	 mfxn1YZ/pE1VJ9B0VuxTmA10ejNqKl4gfyiV48rDsLwuGkka+Ug9iA4qYIcNaXiz2owLx
	 9CUNtI6finC20t/ntQsnFEepcl6NXZP0ry4fm4gLy467G+HDe/IiQ1EaqjXJCfozd9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkG4KPtg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D5C606A31F;
	Thu, 24 Dec 2026 15:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkG4KPtg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149AD1F000D9;
	Thu, 24 Dec 2026 15:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127340;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IkG4KPtgN6hRdnEd9CpeqOvTwDy+6TOvNJhmetnHmbnLPoWDVh5lbpOwoU8tGYqA1
	 91HQh7BEcajE64dsk4OlyVPM0r0VEyawajSgjfsZqUDou3DWliUpeG57YiYPbr2jT8
	 VxX5Ymc+6V5EsdFHBAgd1soP99Omk9b0viHwok1a1llgJn5hhRFEE2SWvAu7jJMdeV
	 ZDYDD4eEVX/Hl3wqEzNBnHseLPxRBimV37yN+T0KnK9yLdnXPmuNrmTe1aRW0dHEmM
	 nPj/OAE4pyQ4B66N6O6+bIvzfYH2RJh9gs9ppxV1oa9Iv9c/waN8lRyBTvMiqlCBOF
	 KFA2rPZxal9Tg==
From: netdev-bot+sinfo@kernel.org
To: Mingshu Liu <17868388227@163.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 netdev@vger.kernel.org, virtualization@lists.linux.dev,
 xuanzhuo@linux.alibaba.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, byu@xidian.edu.cn,
 Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: 
 Re: [PATCH] virtio-net: ignore announce requests without GUEST_ANNOUNCE
Date: Thu, 24 Dec 2026 15:48:59 +0000
Message-ID: <179812733961.3287.4598153950591738642@kernel.org>
In-Reply-To: <20261224154417.75606-1-17868388227@163.com>
References: <20261224154417.75606-1-17868388227@163.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
