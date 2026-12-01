Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086719;
	b=edYTJbs059EArKyDzDjOZ+oxlPgzIOoPnhB9Sfv5YepIyzclsvBM6/OxOEQXc60YLDa9
	 zY+wIxrfMg9hrX4cVRjxiD3SyB5raya8NTs4Tv62hZ21I0gIILoxAtuZiDIVQjel4cxDN
	 YVdqIDzXIkthSP9DbpxF9k0FHs+oO2+ind20W0b0YqT2srLaJqk6j1nWVt/KLJhuQHvQ6
	 VzfeOk0wQEaKlD4vLVKvOS1CFqsJ6+afqHkBEkZ4PlqnGUCEXGTk0lrivL3CVE447GajL
	 iPk9jpC+0DhUOeoagHKIqmULdhuw+7byWLmn3SJ8ceF/sFm9NjMybDBX2MOSCITPikA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=kS0wkx8VMZVtiD7PmQIokX8Q27xDl9C3ZeOQIjgAR3h8A/I7T0Ao4XDagkTuk42mT/YB
	 E+x2GqnzIFGTIcwPJt6J2frkdWYk4PHLv+sCRN+ll/NwcUw6ktJSubMRUIh0S2OzDJWcX
	 D0BVSi0AXLeXMZ9oguwrtHh0D249H057LAtu45I2L8Tc/vhNwAhqzjxWg0wMEzWVNFJRc
	 L9xErTcpswKOGohTN8qhueOdT+15Tv6FMTZ45SlPoW3KjOc7sgJloQWSbr9Noij7BDxWv
	 65h6M3O5zAZxwCJdA/V+lJl6h8ZYXBscuNbgbNs7ngPnhFJK4S3RldzQHMkufpX8IZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bczTpr2C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2477E606A320;
	Tue,  1 Dec 2026 00:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bczTpr2C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF4A11F00893;
	Tue,  1 Dec 2026 00:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796086718;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bczTpr2CDHi3jF0u/5T2v71bkMF/60eSBSA/BieLacuGIKepWWD7PFPigLliCx/PA
	 Ix4dmwGEhCaO3v+Lls0AyRHXIQhpQ11Ikj3R4E1XocjwWPCB1akdEv+fhTW4AMkr+r
	 mT4grrFejznEGkItdg5Q/fv6t988sAoYF6Ju4ySIYKb/F5i4QExfN6qQdqphLd8jIA
	 1UtJUmcjt28YbktEGitaAr7GAoxLWEflL/JGRKjdb3p6ysODLzoDdzjXKvqkjDZuxB
	 5Gw2LdmwF/B75zndaU/uDNsfgShWFrwMqcotj1w1zJvgurgMDmcFizuLdVJYVNVuy0
	 AEXw+ogTRaLYw==
From: netdev-bot+sinfo@kernel.org
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, George Zhang <georgezhang@vmware.com>,
 Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>,
 Willem de Bruijn <willemb@google.com>, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Kyle Zeng <kylebot@openai.com>, Michal Luczaj <mhal@rbox.co>
Subject: 
 Re: [PATCH net v3] vsock: only undo SS_CONNECTING when connect() fails
Date: Tue, 01 Dec 2026 00:58:37 +0000
Message-ID: <179608671745.3305.333264500207226927@kernel.org>
In-Reply-To: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
References: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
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
