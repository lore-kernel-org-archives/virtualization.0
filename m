Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330198;
	b=iwg8AzRHnZK/O992f1pB4+po0Ty2osO+IjZAFoMGwCv4Ow3P/ZCz/jNFWYWdldn0oClM
	 pw7k1ALQPU3nLdBOu+1KNqR7Z+GxASyH6/6cvbV+BMF5jz/+Ar4uVvEi0saizAhn/UxwJ
	 oyPrIVe9kx2aiB+cumBGI3MFYvplzva1AeOBn1KsQWA4/ffc1+d9ChpYVib3BpCoEjfxC
	 M8GX8AvsgV3RkMakprf022FgsDNTt6p/Mil2m2VfaAgVm7lodtZm2XEphBU8fVF2g8eor
	 jsPoC5esYhkYNchmL9oD9+sAtqEcTVFXa/pyQ+eolpMOMqDrmTSVInuOunfjeXnVhLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330198;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ud97tCk7GR4r9T617MYRWSKUTKaaBW413tT5OUjzQ1U=;
	b=nMWw/hVbtx63+9ESyme45hW4ODbKGUlIZjFMbPD/sZoA7+W4hAipjyysDEwdbjztxKVG
	 aLury6hPyhgHBEN8hFbZ5ygAVUWcNTzYkztmFNbpDXQNYp1PHxnvGfrKuZLEKJWgmowzT
	 ldZ62JmcfDBX148r6seiEO+JqKIBQ5fnO/eeG+l0DflOYNOJbySeKnz+kmfKf1d9/jSgS
	 aiQZh5jguMcd0PQW9KtQ7G1cvJmKdn2euM5cEruqc6+hpzouwnFIYfL59H/uIC2OGOo+n
	 Tk4QvUy+jg0jfebfD4GcMmFcNcBoHEbc2h+HY3zDC+W6Sq9PtwG5067nm28A/KDS/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=PoY3MTNT;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DB27606A68D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 10:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB27606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=PoY3MTNT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=PoY3MTNTj5E8DFj/WQbmPF4Xk3PNZezuTfNsw4Zuec0kOQ2UGdyFREUiq6Jc9FESA+J1L+CHz5xJI
	 Rpob0Km95oLG4akHztkBu9gJULQ8QxZaYULO1JkCy+SbM9RutoeXU5Quo/JjcgU7MyQwtkdNFAYQdq
	 M1sEAU7g+d/66Y9M=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b21150903c-43715;
	Tue, 15 Dec 2026 18:23:06 +0800 (CST)
X-RM-TRANSID:2ee26b21150903c-43715
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b211508fa6-57647;
	Tue, 15 Dec 2026 18:23:06 +0800 (CST)
X-RM-TRANSID:2ee66b211508fa6-57647
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Amit Shah <amit@kernel.org>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a failed restore
Date: Tue, 15 Dec 2026 18:23:03 +0800
Message-ID: <20261215102303.1039-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <2026121512-guiding-reversing-07cc@gregkh>
References: <2026121512-guiding-reversing-07cc@gregkh>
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

The splice check was a fast-path bail for the persistent unplugged
state; the authoritative gate is under port->outvq_lock in
__send_to_port().  The truncated subject was my send-side bug, sorry.


