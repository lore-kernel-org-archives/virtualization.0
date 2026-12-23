Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014291;
	b=KlO82e1KzCsEQzT78yxGeLMU+B2AMK9PjudqRz5tk+9Pog8+j2wOyOcaQrSG7bB5n6J9
	 g8yPm+5YNIDtTUauJigrfY9NP/Ndikc9CePq7LNLszATjq5Fqbtu0j4BdvCr0sBpPhqNZ
	 DStU7ofTFRqNTW5sDF/PfXdwV6OPgD3muK5EHqRqRc1IdlCuL+o3VehBoEO9ngV3J2tAG
	 7kmJ0ac7kSSxjvwvjWlC+APPCGEu+VAoEpFwvZbaJHY7YLzTad4+ugRw4BOBoIn/ImBcJ
	 IpqszYuiDfOQKznPWjX+NR1maJgerKatzwdmXUT+PPZs++O7I1rfHkDInMdWpU0R7JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014291;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HCPny6S86Zp88/YvFWzHyKzUgkHdOq1/lKC/OHEZyAo=;
	b=V0DZBRawbXNiBf+6779f2ZSPm7bzb2GzVQ/adtSfWKkgCshJal+E3d6Bs5xsw9IT4Kyc
	 bYzc+2cZCMVvYN16j8jDFWB0+G+bA9sHrw5rh1I0tlJhYskgYjffJk+yLnn3mpwQpqdrV
	 8DBpGcDylNkmK9RJAsXgSVnXVYe4+90arc6tLthocivV9ghaRiy9Xl176FM0u0apEnSp0
	 EUoqYXOm2ibG/YtSPwkhrx/CwXaPEw9+4u+Y/S3UFy4vh+Exa+aqKhXglM05r8maTuUDp
	 zGSyG/bTXzUt39xLFm2lYA03yuF7/Ma48t4kT2DQAXr7w7fLhlVEzDqZe0K/eGXPxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T25TczG3;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DFA606A33A;
	Wed, 23 Dec 2026 08:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DFA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T25TczG3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798014291; x=1829550291;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=HCPny6S86Zp88/YvFWzHyKzUgkHdOq1/lKC/OHEZyAo=;
  b=T25TczG3f0kM82tlRQLD/xhUNj1XSxoCT1O7aW+yj7xedXh4PPn+ugsR
   hTuiTqr2h6CJILbUMfPuatRsmi42OO8RYpmkeeo7geyXRnKUVPnF66rzJ
   yB1kEdUoZFhyUGuV5BJ2ryXJoL9X4uuNex1th3l8mlqsZQIaKFhZVsniW
   maRa0d635St0DyyBMjtr+Qvb95SwvleltAeMv92AtUGWgqVG1Djt3yShI
   nCRkJxmABV6GwGARCR2jPL4w+0mcnZPeYT9dirL4VLR7Q+gGFH9LHchM6
   UcxYLyxVJoiaYUo6zO1REAp7nkNKFkh/amph8FGEepUeZktwEDU8myBVv
   A==;
X-CSE-ConnectionGUID: BWDrCl+CT0G87xYqWmvQCw==
X-CSE-MsgGUID: EjilvSVqT5mqIyUdbdbhuA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7100515"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7100515"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:24:50 -0800
X-CSE-ConnectionGUID: wehZ2ASrSz2acUUh/P37yg==
X-CSE-MsgGUID: 6dlpHB5HRxSpZBPQ8BD1ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19331847"
Received: from xiaoyaol-hp-g830.ccr.corp.intel.com (HELO [10.124.240.8]) ([10.124.240.8])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:24:39 -0800
Message-ID: <f57379ca-4d7b-4725-a74a-6d0e46fa86f2@intel.com>
Date: Wed, 23 Dec 2026 16:24:37 +0800
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 02/51] x86/apic: Add CONFIG_X86_LOCAL_APIC=n stubs for
 APIC timer frequency APIs
To: Sean Christopherson <seanjc@google.com>, Kiryl Shutsemau
 <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>,
 Ajay Kaher <ajay.kaher@broadcom.com>,
 Alexey Makhalov <alexey.makhalov@broadcom.com>,
 Jan Kiszka <jan.kiszka@siemens.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Juergen Gross <jgross@suse.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd
 <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev,
 linux-kernel@vger.kernel.org, xen-devel@lists.xenproject.org,
 Michael Kelley <mhklinux@outlook.com>, Tom Lendacky
 <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>,
 David Woodhouse <dwmw@amazon.co.uk>, David Woodhouse <dwmw2@infradead.org>,
 Thomas Gleixner <tglx@linutronix.de>
References: <20260806233609.212337-1-seanjc@google.com>
 <20260806233609.212337-3-seanjc@google.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20260806233609.212337-3-seanjc@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 8/7/2026 7:35 AM, Sean Christopherson wrote:
> Add stubs for the apic_set_timer_frequency_{,k}hz() APIs when the kernel is
> built without support for a local APIC, and drop #ifdefs in callers that
> don't need to check CONFIG_X86_LOCAL_APIC for other reasons.
> 
> No functional change intended.
> 
> Signed-off-by: Sean Christopherson <seanjc@google.com>

Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
