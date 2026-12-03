Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313115;
	b=PRkSriiDSYaqV/BOJGM9XmHbIoj1cMUWn4olXG+gNB9Mkwd1GD688zp2oZR08xw/sBQc
	 iY6y0ddxokUhkQMgA9hgOimI6xJbOoFKWgn60cq3N4seN3SZHzc17qJnYZKggUbGpsiyq
	 64ZSiPWoUpc+MXdpMwZue9PT9QT2F/55RRpBHO2dvtvU9yTfbjkx/RXtW+CihhG98R3z7
	 FqcstjXiWxKHYomv4VKL/Q2btVYIssH9O+oPzitsE7/r+ZNDsVMlE9aZ6oxVaZ3TR7KBx
	 qE+AhnK0s2ojPcLEWIs6Q8GV8GIiDG0Zr0dlqsl0oRJY/afHCD7uUEN2lJy3eWrqQiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313115;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aHrCRdTOX0LXh67uGDoaYiYqd89lUP8ocOv7h1NFGvo=;
	b=aojU6Are3Kcj1D7FbJGDVssM1kmZgj2BG29EnhXsehVMPxNjtYgoNv/SZBaUNXyKzt/E
	 /sGv96IE2PdrnCuI6zxxI9GhSKalpa1/2AZ4ry0yCP5fU+nPlRT480St1ls5O8XFpPkfX
	 +8AI3WcFtsTf4KDOHKfGUvmEodC7t/cBykV95M7N3BCeye5CXzJOCwI55kIsM0ApNDUF+
	 xSlg2UoEMlflfjv8LCK470BSVD9VtdNp8/qWoyqE9Sb+NXKiI+BTNOVQrd9lf7LqhzRfd
	 Pq6p9fcD0yvzPgfIncvflqodg6HsEI6zNz3ph35jonkN/drT4PHTD0Dm+3qMEGG75DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VT4c7hWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A14606A337;
	Thu,  3 Dec 2026 15:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VT4c7hWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97231F00899;
	Thu,  3 Dec 2026 15:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796313115;
	bh=aHrCRdTOX0LXh67uGDoaYiYqd89lUP8ocOv7h1NFGvo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VT4c7hWutR42GW7z7QAHZ+9r2kxJLkxAaMurVWnUVJszt9k7cTIJVOgKWxtR+5W+z
	 Jk2mTQWuTNfzpb+5xg0CXIaiWxILCUW6NLOAm6G3+MHF9xWY1asa0f/dwB2jayrTLh
	 zLch0oDW6dH8nvzRHJskL2XW2Bx0CBEkxDM3GAyBn2DGJV0iKCYPwpytzvkAb2qp5i
	 bX38tA0BJbT+58ivtzE36rDpoqgXELOnOgy/ps7J3xBFfoOl26TsDpBNNpVtb/P8lP
	 gp0+24YP010VJvRRHM/mfnAh6P6zLBsC1ijuCcyj83i26YwV6NLv2OTAu9jMRs0V7n
	 zptlHizbPypTA==
Subject: Re: [PATCH net-next v24 13/14] virtio_net: Add support for TCP and
 UDP ethtool rules
From: netdev-bot+sashiko@kernel.org
To: shshitrit@nvidia.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowang@redhat.com,
 pabeni@redhat.com, virtualization@lists.linux.dev, parav@nvidia.com,
 yohadt@nvidia.com, xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
 jgg@ziepe.ca, kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 edumazet@google.com, danielj@nvidia.com
Date: Thu, 03 Dec 2026 15:51:54 +0000
Message-ID: <179631311432.3146.7099039735605565135@kernel.org>
In-Reply-To: <20261202150502.3350030-14-shshitrit@nvidia.com>
References: <20261202150502.3350030-14-shshitrit@nvidia.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The last Signed-off-by trailer in commit "virtio_net: Add support
  for TCP and UDP ethtool rules" is malformed.

--

virtio_net: Add support for TCP and UDP ethtool rules

This commit adds the TCP_V4_FLOW, TCP_V6_FLOW, UDP_V4_FLOW and UDP_V6_FLOW
ethtool flow types to the virtio_net flow filter support. For these flow
types, the classifier gets a third selector for the transport header,
matching on source and destination ports. The IP protocol or nexthdr field
is set to match TCP or UDP.

> Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
> Reviewed-by: Parav Pandit <parav@nvidia.com>
> Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
> Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>=

[Severity: Low]
This isn't a bug, but the last Signed-off-by trailer has a stray "=" after
the closing angle bracket. It looks like a quoted-printable soft line break
left over from mail transport.

Could the trailer be fixed to end at the closing angle bracket when this
is applied or resent?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202150502.3350030-1-shshitrit%40nvidia.com
