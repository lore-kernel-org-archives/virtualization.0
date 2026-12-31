Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745413;
	b=CIVK9z/dw6ZUpR10kBsnrwaJUXH0SjoPRP74LJY57qpxx3xyFKzCO68Qn2XmrBL8qu79
	 Myt5+w7BdpyNa6bdx7E5UreRGqcOMIuBiOgtASsaoZQ5Xa7T37p9/oAyv431Tin6m/Sfw
	 Br5XrjokapNBexMh6PWfAR6Of5AAAA3doNjtwrr4Gjmmp0LfZdfEfMv3BhCZk9LxdrJR1
	 cEWEkE480kXNYamxySSN+kNzb+HKMraOcmnbTEHloQg1/Y6MMxeZt6HgK+fLME6B0HSje
	 XzljmUVVvs71cbLd39o24PQWUnPovkqKQrmsT0gShEpMOs9W7LdKTqdqn9QxgaVar+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745413;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vV/W1Z4bZIs5jqyvzn1u+Xv/ZL/Vxi5y3rKomqtVdmU=;
	b=jUR4AWgXBMsRBwSKI/91MP7n+9Y4BqGjg1Ax2z/S8clNNdRF+/Qglmj6S51i7k12u523
	 +NlMg5skKybHZ/AN4hd001gIE3vB3AHigoeKgHuXltBDKj6qMzMN3acJGKGfNCHRuwSih
	 uxjuDtMdwcuI33C6h7cZGnxBPeNl9WlhTK7B376HKH3wX3aGBI2PZqiCOuirOKG/pcbbh
	 3UuAl4ArKbTnd+Bbt/ybpVXehmT6xKHNkwf5R7uHORtLHUZXDzehoLmB4y1kvaTGZU2Ih
	 0MDZNhhdSFY8vEJPUpblw7xD/6n9+kH/l/gZcvfpOvxU8PuThE3Ipmced4OrDEZjLrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBBdTBnC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6859B606A31F;
	Thu, 31 Dec 2026 19:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBBdTBnC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429F31F000CA;
	Thu, 31 Dec 2026 19:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745413;
	bh=vV/W1Z4bZIs5jqyvzn1u+Xv/ZL/Vxi5y3rKomqtVdmU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EBBdTBnC6U6OWHYKU6FQsoAHFPVHmiOO9nvJsIskAQwBYxKWrbJ8AElA/H4hSBdZl
	 N88W99/cYtM3ivbAy+iQg721PsdXvbBZqCiQJj34lcmadOWjYMiS/TgOwrk3OWJqw6
	 ZJuA7KYBQda1IPQSBk64Q335nKMiDCtZE2LHbqZ6/Z+FbHxsJWREHYVs3ReakqLvlS
	 NGk4hFtee0/E/7KsYnpeA9OnObaiI+q0QeitCy5k1NpyrH4XGWuMIbK8aO+R6zZVEl
	 u6QUXk/ZHqzE7i2f2oumoHHYDDtI0mrsc+Z4kwgl3qlx52HNDvpvJdBSD/IbODl36i
	 ShdIO6YWXcYQw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D0DD380820F;
	Thu, 31 Dec 2026 19:30:13 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] hv_sock: release sock lock before sock_put() in
 hvs_open_connection()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874541178.4157065.1760526459374522709.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:11 +0000
References: <20261229055841.218990-1-xyangxi5@gmail.com>
In-Reply-To: <20261229055841.218990-1-xyangxi5@gmail.com>
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 sgarzare@osdev.it, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-hyperv@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 29 Dec 2026 13:58:41 +0800 you wrote:
> In hvs_open_connection(), vsock_find_bound_socket() takes a reference on
> sk before lock_sock(sk), but the out: path calls sock_put(sk) before
> release_sock(sk).
> 
> If the socket is closed via __vsock_release() between
> vsock_find_bound_socket() and lock_sock(sk), it is removed from the
> bound table and its other references are dropped, leaving
> hvs_open_connection() with the last reference on sk. When jumping to
> out: (for example on a state mismatch or vmbus_open() failure),
> sock_put(sk) can free sk before release_sock(sk), causing a
> use-after-free.
> 
> [...]

Here is the summary with links:
  - [net] hv_sock: release sock lock before sock_put() in hvs_open_connection()
    https://git.kernel.org/netdev/net/c/46c4a1de2142

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


