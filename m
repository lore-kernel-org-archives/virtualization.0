Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350540;
	b=yCtN1lVVRLVfrr/UuvG9aQvDePrixBChPcArYs97HV5SGcm/NHBoeT2iHG9o9WtluRfL
	 VVabGSs7IRezz0lprrP2XyD+UA40DAwi8RHudcyZe7Hf9PuDnhV+gX2XyWI/gjixqesUW
	 WVgWdGiLShj6pJ3xSIy9+QdV7BW4ekG5SBiAy4K0c/V53h0YflbdFcoV7xFciCVMu2kau
	 C81dZEMdKmhkXMhHXIQM9z7ZDLbe4zoiykIGV0gRVwNmEEU2jbWRZa3s4wuKpPSeNxC5l
	 0JDVtegvkoHEU53/w14fK2kkBsXVcb8tTP5aC8JWyM7ueH1u3V5TrpfuK3lHHu8mXvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=Zh7kyGm22P9AS7P6Ff3F3pXilzb2qRvZZKO0NNhBOGmy9QmoCSU8DWim+kvP/hmLYMHM
	 WcILWSETuBphDTJxQv0q/m3msQGBb2jLyMkv+FS3Q9Ta1Kyf+GpIs6IJvfGxlWYdE7v4H
	 Zt5dh687md8viL3RRI58gk+yIGbo5h6Hi6MmiR+3gn13l1y8LF8c7ZbakG6eZz6YAcjnq
	 NXuAjKV2eWBiTfAEbMh5afZFxll+c7NJEyL6PbCFiiagLykt/bMPL3jk/zhrY+ldLmOfb
	 QKiAZDOhSk5RxC6YWcVcODDZDfCyNRgCgkRoAErsZRZmwYWutqoEvQrgIEZLrTMiIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAMv1xV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4DD606A31F;
	Tue, 15 Dec 2026 16:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAMv1xV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327151F00936;
	Tue, 15 Dec 2026 16:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350539;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iAMv1xV9mpk1jOA/tHJfONe4ZVuWv5IyjWgpIfr03qXLDAkaJBNcQvMtougis1nV9
	 mvjILg/RrzZ7gN+9zU0i/wM2kR3Y3rIgPX2vYWGBHBZS+95ze+gfsaZSCkKswXBs68
	 WaG3+FbZPJUdiQExWTQzkZA3LBpKRGrVpPcC2SeMxO5vlif4A3MWNi6DulVPKTuvoS
	 T06rZAcGxX1HisnES5DAdZYHx0lwbFybmPPKybql8OirFzH/HIkZVTExAHuJQRUFeq
	 8s2PDeIvowoaLxGZtl5PmmJfb+rdXclw9HjiYvMokdsETnxWjEdmPX5gC8/130RTYF
	 B3Q4JaUuUSP2w==
From: netdev-bot+sinfo@kernel.org
To: Michal Luczaj <mhal@rbox.co>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: 
 Re: [PATCH net 0/4] vsock: fix loopback ns local-mode SEQPACKET permission
Date: Tue, 15 Dec 2026 16:02:18 +0000
Message-ID: <179735053872.3294.17481028953847557399@kernel.org>
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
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
