Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076653;
	b=fySjBgVTfgHPWidu1bMaMY+aPeDeCV2bULM1ZOzEeqO5AK4C01T2c802IY9m7i45dr1A
	 geC89kE7HDOYd3twKXqiTkJBC9ArqSKmxb8gNdi0nkJb67EhXxuiKRWeaLS04liYE7GLx
	 l6NRltwa5mD05VPNd2Ps4mabqshcXxf1slx/pYyjV0G3JB/KKTDPtH6KwAhO3pJW5nZNQ
	 OrCuiZrbTkuI1lWlhrmET8uTlNcZbsySqj0pFopLAYA5/g760RazlfHg1Np+tjunnDOrm
	 WrhTZRHUk4LbtfNRLfNZzBbJl2UKNMyvpFoSr3YzAAyAwhFDBuunkn48Z7hEpMc/9Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=GSfyrJfgik2WaVZd39frAAJktbJbDJ0DmGc861EglDXAXbQ5QyFD0rbGqONUoOIFk8DN
	 hzqeBo8nL0YCLhg7OeRK8jyriWFmCAdaDttd3JdLoBDwq68v79PdxZTq6k3JEGAKngxm1
	 hIekW1NGmrN1vYBJ5XueLhQ1qkSmlMOq1EEVglNtIU/uCDaoFmZwFIyFyie/nxGov6hNF
	 V/2Cql4AZRBnHdsU4lysKWl81w6qC2W8/dd80bEuEDEFtsWXq0Aky0xNJ+JJ6i+DnhzRd
	 Y/wT/NHypH8iEnoHl87xs5MUVjLIZGbfPyq9UuU5QhES6SiwThopPMCAABMxeNFCCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVeqxx3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF927606A31A;
	Thu, 24 Dec 2026 01:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVeqxx3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB3C1F000D9;
	Thu, 24 Dec 2026 01:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076653;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dVeqxx3cYt1rjBpdLqRez0D7Jtk8ztG5+UtNiGOsRWjfte4FJJYESNtsBeUuON2Oh
	 s2vnnAdb+ZFxXk2jKvbZ/xQvBMQxvOsf+hC3UMTPbAl3LlxlR22/ZFjNYDjIU2m9A1
	 MFTEOWqFPkb0VKJc/KMGP/R2HXQkiIggQDgb9e3JsA5Mitidh890NX9pwo5zlFxq0n
	 WZBZ69wSceAQFcb6qylViNPlhiFcif4+v+rrR27786M7X1kDeLLki4GaGl2PyEECjh
	 GP9B61lUUK92/rtsrkpB/GwBHXzwnPy3JkoxUbtqUV1uwEi+SsehvUaSyA6qsoS2qa
	 T+/ngcKkgp23Q==
From: netdev-bot+sinfo@kernel.org
To: Quynh Anh <quynhanhhh75@gmail.com>
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev,
 linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com,
 xuanzhuo@linux.alibaba.com, eperezma@redhat.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 gregkh@linuxfoundation.org
Subject: Re: [PATCH net 1/2] virtio_net: validate the device-stats reply
 before parsing it
Date: Thu, 24 Dec 2026 01:44:12 +0000
Message-ID: <179807665242.3287.1563798380342894016@kernel.org>
In-Reply-To: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
References: <20261223083546.248970-1-quynhanhhh75@gmail.com>
 <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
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
