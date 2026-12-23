Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043822;
	b=winb5ZtXHevHGC8HsMMrV7qL38fIV0Nder2J9kX7lNceypQ+k1swqg8hJZJZRsbyWkz3
	 Lc/KCdbyYhLqqDj90Ns6GqLZFSxB+TedbYNxC9XCvwS06Oji9K5sxRXcDf5j87VCRQbVf
	 Pic7rjjmHh3/3OvCf610rAHwqZixHPWusVZdsnCw48UGm0p9tSl+F19NRmtWglr69YXvx
	 7oHRfZHHdFZr265egmVHqGbgM5IeQl/Q7a1Ik6ipgebPHXatMyrVC1cwh2QXJb7uzcBem
	 iC8eCUsH39iaWrV4a+zYybdKPfoR89I/UuYk4kHqF12Qlhq+JWWvcWsGPtCPcaMMGgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043822;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eHNYJ39rrMt+9Fi/E4aNylXMWmB1l8z9g31GXBUI/Lo=;
	b=gj8ZninGEBd3M9WD4AyQ8o1dZugKOqPMYvKrmBFcyq+m36BAUoiLHcTgbq7fGaXWmu5O
	 C7dbPlFXK2rk/EHSD6tNpfH+RLgnc0CsBzEJe0KWtrL0kp5bGcSbyQeKdwKIvU9/HkzzJ
	 h1XQnJeAApWDM7e3KG1+MLw+LXUI0OS3lsIqbj/iDs4n5+5gvxmIvRGhpGmuLXyjXnbgm
	 ecFW5mkdc2nAuwhn20WDYLwK4jl4S0V4wffq4yMmr8Ko5fKKUipApYdU2YJ6im3jnjf2r
	 p5yEt6INNOs6r/D2NUS4ahiICYmoHmol0Kbr2l0dcIWWp1X6ODmzqZJ/JKVh9NkmZdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0749606A333;
	Wed, 23 Dec 2026 16:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0749606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798043817; x=1829579817;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=eHNYJ39rrMt+9Fi/E4aNylXMWmB1l8z9g31GXBUI/Lo=;
  b=FwcdgKPwCWQ22RINS5AONS4TPX9Fk4heNCXUMFNZyWOpQ5TQXU6gEMv0
   vqTWUmusDU9k6iMDTv5YPv9Dw+/k0dmJejowpMW+uw7MX+gHnUB/ThAEw
   TG3gDV1mtMLoeRdM+F/2hHMipGuH236kL4dvvLXf5DvKk6Q6cF3GJ7D+n
   Xe9SLrg8Fs/fbsilzV8Efd0uHL3BWZQPiWs8vC7DIV2xED7pRsXC0LTq3
   Xm2MXhR5aq9PQf/wm1sgh8QgOZYmtdr5FAMjHXmnx4s9neyjqjRuEowlX
   R3oNlr9d5MJTjlUVV5RXcrCqGLZa9Co89fIN03OYA5hpe9gvdpSOoiHl+
   Q==;
X-CSE-ConnectionGUID: CHAQ2RGoTHON5fx6gihKRQ==
X-CSE-MsgGUID: COANwSrgQcaCgZKaeusUdA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7301080"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7301080"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:36:57 -0800
X-CSE-ConnectionGUID: xgOcX43XQHGL6oK5vfW9Mg==
X-CSE-MsgGUID: ZAduDR9zTUexOz8e3n0l2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19062248"
Received: from xiaoyaol-hp-g830.ccr.corp.intel.com (HELO [10.124.240.8]) ([10.124.240.8])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:36:48 -0800
Message-ID: <4d8b5eb9-bb56-4e5d-925b-5b21b1a997c3@intel.com>
Date: Thu, 24 Dec 2026 00:36:45 +0800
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
Subject: Re: [PATCH v6 10/51] x86/tdx: Force TSC frequency with CPUID-based
 info provided by the TDX-Module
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
 <20260806233609.212337-11-seanjc@google.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20260806233609.212337-11-seanjc@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 8/7/2026 7:35 AM, Sean Christopherson wrote:
> When running as a TDX guest, explicitly set the TSC frequency to a known
> value, using CPUID-based information, instead of potentially relying on a
> hypervisor-controlled PV routine. 

I wasn't getting it until I realize that x86_platform.calibrate_tsc can be
overridden by various hypervisor's calibrate callbacks. Call this out clearly
can be helpful.

Another thinking is how about making the CPUID-based TSC information a general
higher priority. It's architecturally defined for Intel CPUs at least, which
covers TDX as well. But the WARN_ON_ONCE() is still needed for TDX.

Out of curiosity, before or after this series, KVM's get_tsc_khz() callback
takes precedence over native_calibrate_tsc() when kvmclock is configured. It
makes virtualizing CPUID.0x15 uesless in this case. Is this the reason why CPUID
0x15 is not supported by QEMU? (I don't know if any other hypervisor supports
CPUID 0x15)
