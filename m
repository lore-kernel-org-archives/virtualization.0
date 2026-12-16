Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452713;
	b=wirHD6SbPDWgmRZf/8dIx6dE+inFUO83IzdkibMDPy7cWtVbZE3C4BDaD43panahzWKg
	 hCS201XQB3LRuoql8dUhutLMBWfcj3l/EwhdJLlcykYSxJyte7vxB8Y6uhU/ZU48sYZP5
	 Rz+OPBp2v4qz7lH6sfQtXJJmopiTfR8tC6TI8dOU05VGCD/3FXVf8FolwPLFLk68NNiLn
	 czt0XSG1cHOJFTHFxif71/X4kkgINTfdLQfPuO+sQiZTVNlwde50NELdc7EiGBqMx8gy7
	 jz1h097nQHP28pQT6iL2CEbwBXnT/jFIrTolyolhfSU7osIPYxNmprUfr87SJdDzB9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452713;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=URVNjfsls3XjTxIp1pnnRZ+pLrdUPwcc5tJ5h1ix+3Q=;
	b=sb+C/1OlduKUyJXMclMZ8fhVN/opw/uNPLNGYoxHAS9C7Lffj2Y6h41EKH69C5R2m/4P
	 cJNXnnZhNahZEWcZkHxfXpeMGsui0cm9b2mJ/qx9H3GHEITIAfJj1kWBngOyQ8dE8T/i8
	 XORmiN8h7sb3nbFPxRk3Fczr9SKqXcODO8wS1NwjjkTbjKNPwSgLlbPYtESSXSunb6D9u
	 4+4ppN+RqprJhSvAZCD3v0CfKk32KwP5mhhsuYEmowKwltIRfLzrZO3fhiwtWwqWD5mJ/
	 M1rmYzNoZFBRETf41cdQcgxq/WKdLGVm1rG1CqjF6Ju1UaaMSCNBHbTMTK5hDBm2Uvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bQykF0hW;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074D8606A339;
	Wed, 16 Dec 2026 20:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074D8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bQykF0hW
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0C9A240E01B4;
	Wed, 16 Dec 2026 20:25:04 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id UNUHZ9G92FbN; Wed, 16 Dec 2026 20:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797452701; bh=URVNjfsls3XjTxIp1pnnRZ+pLrdUPwcc5tJ5h1ix+3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bQykF0hWMtUegribgsqZrxKqbr0ESks+9puDTCKcu0K4RVYtpDn6EY/Hjnp5Ktf40
	 iLiKRrZSkZ0q9RyyOHDqtt3Jjl3irAyv0iMW/Y+rBXLdnYQbMFzzjf6OGwr1V9t78Z
	 nN37rQkZeXc8YbzyEuBJ7aB2FjEZzJtBzgl/WE07oxOeye+Q7xhPhUxDfColMAW6Qm
	 DInZ7AcS+w3UX0NKit4gQVmONNaAXfPEt+wQ2bru6a1UQ1Q3qRaqUtZ7vdxm4WPPCb
	 KGq581bAaIpMFHwXW8TJnfnj0l2CQxyEXeEkrdw2ZjAiwRkvaq1pYPUPcIFrFonUHt
	 lcHBnD89UIuNUWbPLtF72tYnkZF69/H3rSD3N21/ILX+dFtpj2PrPUBtWiw0CuNYIm
	 CnECfrTyrIvM2rYRQ7+pCZuANOgdLWedU4PjNrf9/LwhuHdZPzbig6fGjcLW9TasgV
	 f8ig+hfMuDlbWUzp7m4qHKuTZQ52L/C1oVl67K6CsqTyBoRqqFa6jpQ0ydjNm/9cCL
	 XmpnS7yG7PVQr70+uCRhBwZ1Un1gcF/NDpEJF70vXZdPbwZAqHsxcZF9LHsS2+ksNs
	 +mv0XA6mbhQsUWVVtPUIqm9w/om0BMTml/R2KrWPk2yatWeswzwLWXfqcvd9N1FdGZ
	 hB25SgDFNXc4Rvro+LvxGZP4=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id 00BA840E021D; Wed, 16 Dec 2026 20:25:00 +0000 (UTC)
Date: Wed, 16 Dec 2026 20:25:00 +0000
From: Borislav Petkov <bp@alien8.de>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Sean Christopherson <seanjc@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"K. Y. Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Juergen Gross <jgross@suse.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org, xen-devel@lists.xenproject.org,
	Michael Kelley <mhklinux@outlook.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Nikunj A Dadhania <nikunj@amd.com>,
	Thomas Gleixner <tglx@linutronix.de>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
Message-ID: <20261216202500.GAayLznB8JjUQS647o@fat_crate.local>
References: <20260806233609.212337-1-seanjc@google.com>
 <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com>
 <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
 <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>

On Wed, Dec 16, 2026 at 11:32:05AM -0800, Dave Hansen wrote:
> I honestly can't think of another way forward. Maybe Thomas or Boris has
> some other ideas.

Looking at how overworked we all are, I don't see any solution besides
splitting this. I have had Sean's series on my to-review list for a while now
and it just keeps getting pushed back by other urgent sh*t.

Unfortunately, I don't have a better idea here...
