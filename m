Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224120;
	b=yZZLsmWElGDLq2qwoDPaAaruyHZaWQpJ9DwXFhhhziK82XtrzS+oQDTDtHlOTThnNCZ9
	 DBiKStAFEYGtwR2fjxY/uSTXAGYNxd6oqGyeI8OFs1h53m/EfYKb2rNQZF/74CBcnmRfd
	 9fvSmewvdPJ3nMrRvkyHZDAUE+3TA72zdJw9C5ZTUxX42agmBRRMHRJ8g0l3nGmKBKnlW
	 CIVuMPAPx5GhaKcb6Cv1+HdaiGQsAmhPOfFMvjBQV1mn/WhnZ5TqgTt3ibaQph/KhxPop
	 LyexZgFd0ZXJdwikKy9r45Wnqgam4oPgI8qJZbl0QOnGlIM0RMutPDbRzuys4xCgC5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=Ls79eQFCrlbuNh8NyNRjunqoU4XBegF+MrITnHNkKmshR4j0gLE4ROfcQ14RAs+vcoYB
	 y29rttjOUN5VXMERGglrm7HBK97gQDgPxvoHV61DrqjiyYpLDOVAYwgt8ylapaQYmwfwH
	 s4bCLF0DnHTYrgdtIkLr7o1hfIi5l87SdvLTRhApE/G8o32grOsShcZsO/qn4FTyEZe7t
	 U6hwP+QFkul12NniLA2lhn0DzqJj5qDg2g2cmbsPOK2QWxys7vxJ41oRP/2rjw9L/4aa3
	 vBgUOADJVrutlahWIdqIBb3a5naUlnEm1BEhu+LdohpaegGQIEkyGkFjHdoiaUsS/iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zl8jda1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEC3606A325;
	Wed,  2 Dec 2026 15:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zl8jda1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 197B11F00896;
	Wed,  2 Dec 2026 15:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224119;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zl8jda1l6sUaEceZNRTfy9l52bHi/v+xV1i2U56fSkZzwtXZYVXIfwz6St17nIJEf
	 fI//Rp+GkpyHz64A9yjdP495kx/F4VLtFStsnJsuVWPLSF0x0S5Ym84zMPqwwttxT2
	 ccjGlzAT+HVz2202Zjy7qS0qHK9k4WdjDSY341ARDnJ+K/8vzAL8iAolraWabaLhcm
	 2dcCHYQRiW5oVo+Ix3YFeq3T6pujFOg5JbZujusWkx5pW93aC57MhQEA4ExQ2/Fo9J
	 0V4bBPpijgwPhroFUrPvVKUi0m8XwIA33R3BnNBb01zr1u0V5EHidF8Pnxpw3XyCmQ
	 IBvwIKOvZ+8Ug==
From: netdev-bot+sinfo@kernel.org
To: Shahar Shitrit <shshitrit@nvidia.com>
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowang@redhat.com,
 pabeni@redhat.com, virtualization@lists.linux.dev, parav@nvidia.com,
 yohadt@nvidia.com, xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
 jgg@ziepe.ca, kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 edumazet@google.com, danielj@nvidia.com
Subject: 
 Re: [PATCH net-next v24 00/14] virtio_net: Add ethtool flow rules support
Date: Wed, 02 Dec 2026 15:08:38 +0000
Message-ID: <179622411863.3305.7583263037035123914@kernel.org>
In-Reply-To: <20261202150502.3350030-1-shshitrit@nvidia.com>
References: <20261202150502.3350030-1-shshitrit@nvidia.com>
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
